import 'dart:math';
import 'package:flutter/material.dart';

/// Particle types for weather effects
enum ParticleType { rain, snow, dust }

/// A single particle for weather effects
class WeatherParticle {
  double x;
  double y;
  double speed;
  double size;
  double opacity;
  double angle;
  double wobble;

  WeatherParticle({
    required this.x,
    required this.y,
    required this.speed,
    required this.size,
    required this.opacity,
    required this.angle,
    this.wobble = 0,
  });
}

/// CustomPainter for rendering weather particle effects
class WeatherParticlesPainter extends CustomPainter {
  final List<WeatherParticle> particles;
  final ParticleType type;
  final Color color;

  WeatherParticlesPainter({
    required this.particles,
    required this.type,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;

    for (final particle in particles) {
      paint.color = color.withValues(alpha: particle.opacity);

      switch (type) {
        case ParticleType.rain:
          _drawRainDrop(canvas, particle, paint);
          break;
        case ParticleType.snow:
          _drawSnowflake(canvas, particle, paint);
          break;
        case ParticleType.dust:
          _drawDustParticle(canvas, particle, paint);
          break;
      }
    }
  }

  void _drawRainDrop(Canvas canvas, WeatherParticle particle, Paint paint) {
    canvas.drawLine(
      Offset(particle.x, particle.y),
      Offset(
        particle.x + sin(particle.angle) * particle.size * 2,
        particle.y + cos(particle.angle) * particle.size * 2,
      ),
      paint..strokeWidth = particle.size * 0.5,
    );
  }

  void _drawSnowflake(Canvas canvas, WeatherParticle particle, Paint paint) {
    canvas.drawCircle(
      Offset(particle.x, particle.y),
      particle.size,
      paint,
    );
  }

  void _drawDustParticle(Canvas canvas, WeatherParticle particle, Paint paint) {
    canvas.drawCircle(
      Offset(particle.x, particle.y),
      particle.size * 0.6,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant WeatherParticlesPainter oldDelegate) => true;
}

/// Widget that renders animated weather particles
class WeatherParticlesWidget extends StatefulWidget {
  final ParticleType type;
  final Color color;
  final int particleCount;

  const WeatherParticlesWidget({
    super.key,
    required this.type,
    this.color = Colors.white,
    this.particleCount = 100,
  });

  @override
  State<WeatherParticlesWidget> createState() => _WeatherParticlesWidgetState();
}

class _WeatherParticlesWidgetState extends State<WeatherParticlesWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<WeatherParticle> _particles;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    )..repeat();

    _particles = List.generate(
      widget.particleCount,
      (_) => _createParticle(randomizeY: true),
    );

    _controller.addListener(_updateParticles);
  }

  WeatherParticle _createParticle({bool randomizeY = false}) {
    switch (widget.type) {
      case ParticleType.rain:
        return WeatherParticle(
          x: _random.nextDouble(),
          y: randomizeY ? _random.nextDouble() : 0,
          speed: 0.005 + _random.nextDouble() * 0.01,
          size: 2 + _random.nextDouble() * 3,
          opacity: 0.2 + _random.nextDouble() * 0.4,
          angle: 0.1 + _random.nextDouble() * 0.2,
        );
      case ParticleType.snow:
        return WeatherParticle(
          x: _random.nextDouble(),
          y: randomizeY ? _random.nextDouble() : 0,
          speed: 0.001 + _random.nextDouble() * 0.003,
          size: 2 + _random.nextDouble() * 4,
          opacity: 0.3 + _random.nextDouble() * 0.5,
          angle: 0,
          wobble: _random.nextDouble() * 2 * pi,
        );
      case ParticleType.dust:
        return WeatherParticle(
          x: randomizeY ? _random.nextDouble() : 0,
          y: _random.nextDouble(),
          speed: 0.001 + _random.nextDouble() * 0.002,
          size: 1 + _random.nextDouble() * 2,
          opacity: 0.1 + _random.nextDouble() * 0.2,
          angle: _random.nextDouble() * 0.3,
        );
    }
  }

  void _updateParticles() {
    if (!mounted) return;
    setState(() {
      for (int i = 0; i < _particles.length; i++) {
        final p = _particles[i];
        switch (widget.type) {
          case ParticleType.rain:
            p.y += p.speed;
            p.x += sin(p.angle) * 0.001;
            if (p.y > 1) _particles[i] = _createParticle();
            break;
          case ParticleType.snow:
            p.y += p.speed;
            p.wobble += 0.02;
            p.x += sin(p.wobble) * 0.002;
            if (p.y > 1) _particles[i] = _createParticle();
            break;
          case ParticleType.dust:
            p.x += p.speed;
            p.y += sin(p.angle) * 0.001;
            if (p.x > 1) _particles[i] = _createParticle();
            break;
        }
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final scaledParticles = _particles.map((p) {
          return WeatherParticle(
            x: p.x * constraints.maxWidth,
            y: p.y * constraints.maxHeight,
            speed: p.speed,
            size: p.size,
            opacity: p.opacity,
            angle: p.angle,
            wobble: p.wobble,
          );
        }).toList();

        return CustomPaint(
          painter: WeatherParticlesPainter(
            particles: scaledParticles,
            type: widget.type,
            color: widget.color,
          ),
          size: Size(constraints.maxWidth, constraints.maxHeight),
        );
      },
    );
  }
}

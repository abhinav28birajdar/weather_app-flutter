import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/animations/weather_particles.dart';

/// Animated gradient background based on weather condition and time
class GradientBackground extends StatelessWidget {
  final String condition;
  final DateTime time;
  final Widget child;
  final bool showParticles;

  const GradientBackground({
    super.key,
    required this.condition,
    required this.time,
    required this.child,
    this.showParticles = true,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.getWeatherGradient(
      condition: condition,
      time: time,
    );

    return AnimatedContainer(
      duration: const Duration(seconds: 2),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: colors,
        ),
      ),
      child: Stack(
        children: [
          // Weather particle effects
          if (showParticles) _buildParticles(),
          // Content
          child,
        ],
      ),
    );
  }

  Widget _buildParticles() {
    final lower = condition.toLowerCase();

    if (lower.contains('rain') || lower.contains('drizzle')) {
      return const Positioned.fill(
        child: WeatherParticlesWidget(
          type: ParticleType.rain,
          color: Color(0x664FC3F7),
          particleCount: 80,
        ),
      );
    }

    if (lower.contains('snow')) {
      return const Positioned.fill(
        child: WeatherParticlesWidget(
          type: ParticleType.snow,
          color: Colors.white70,
          particleCount: 60,
        ),
      );
    }

    if (lower.contains('dust') || lower.contains('sand')) {
      return const Positioned.fill(
        child: WeatherParticlesWidget(
          type: ParticleType.dust,
          color: Color(0x66D7CCC8),
          particleCount: 40,
        ),
      );
    }

    return const SizedBox.shrink();
  }
}

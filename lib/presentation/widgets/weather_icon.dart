import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../core/constants/asset_paths.dart';

/// Animated weather icon widget using Lottie
class WeatherIconWidget extends StatelessWidget {
  final String condition;
  final double size;
  final bool isNight;
  final bool animate;

  const WeatherIconWidget({
    super.key,
    required this.condition,
    this.size = 64,
    this.isNight = false,
    this.animate = true,
  });

  /// Small variant
  factory WeatherIconWidget.small({
    required String condition,
    bool isNight = false,
  }) {
    return WeatherIconWidget(
      condition: condition,
      size: 32,
      isNight: isNight,
    );
  }

  /// Medium variant
  factory WeatherIconWidget.medium({
    required String condition,
    bool isNight = false,
  }) {
    return WeatherIconWidget(
      condition: condition,
      size: 64,
      isNight: isNight,
    );
  }

  /// Large variant
  factory WeatherIconWidget.large({
    required String condition,
    bool isNight = false,
  }) {
    return WeatherIconWidget(
      condition: condition,
      size: 120,
      isNight: isNight,
    );
  }

  @override
  Widget build(BuildContext context) {
    final assetPath =
        AssetPaths.getLottieForCondition(condition, isNight: isNight);

    return SizedBox(
      width: size,
      height: size,
      child: Lottie.asset(
        assetPath,
        width: size,
        height: size,
        animate: animate,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return Icon(
            _getFallbackIcon(),
            size: size * 0.6,
            color: Colors.white70,
          );
        },
      ),
    );
  }

  IconData _getFallbackIcon() {
    final lower = condition.toLowerCase();
    if (lower.contains('thunder') || lower.contains('storm')) {
      return Icons.thunderstorm;
    }
    if (lower.contains('rain') || lower.contains('drizzle')) {
      return Icons.water_drop;
    }
    if (lower.contains('snow')) return Icons.ac_unit;
    if (lower.contains('cloud')) return Icons.cloud;
    if (lower.contains('mist') || lower.contains('fog')) {
      return Icons.blur_on;
    }
    return isNight ? Icons.nightlight_round : Icons.wb_sunny;
  }
}

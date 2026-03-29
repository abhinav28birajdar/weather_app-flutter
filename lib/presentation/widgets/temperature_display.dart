import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/weather_utils.dart';

/// Animated temperature display widget
class TemperatureDisplay extends StatelessWidget {
  final double temperature;
  final bool useMetric;
  final bool showUnit;
  final TextStyle? style;
  final bool colorCoded;
  final bool animate;

  const TemperatureDisplay({
    super.key,
    required this.temperature,
    this.useMetric = true,
    this.showUnit = true,
    this.style,
    this.colorCoded = false,
    this.animate = true,
  });

  /// Hero-sized temperature
  factory TemperatureDisplay.hero({
    required double temperature,
    bool useMetric = true,
  }) {
    return TemperatureDisplay(
      temperature: temperature,
      useMetric: useMetric,
      style: AppTextStyles.temperatureHero(),
    );
  }

  /// Large temperature
  factory TemperatureDisplay.large({
    required double temperature,
    bool useMetric = true,
  }) {
    return TemperatureDisplay(
      temperature: temperature,
      useMetric: useMetric,
      style: AppTextStyles.temperatureLarge(),
    );
  }

  /// Small temperature
  factory TemperatureDisplay.small({
    required double temperature,
    bool useMetric = true,
    bool colorCoded = false,
  }) {
    return TemperatureDisplay(
      temperature: temperature,
      useMetric: useMetric,
      style: AppTextStyles.temperatureSmall(),
      colorCoded: colorCoded,
    );
  }

  @override
  Widget build(BuildContext context) {
    final displayTemp =
        useMetric ? temperature : WeatherUtils.celsiusToFahrenheit(temperature);
    final text = showUnit
        ? WeatherUtils.formatTemperature(temperature, useMetric: useMetric)
        : WeatherUtils.formatTempValue(temperature, useMetric: useMetric);

    final textStyle = (style ?? AppTextStyles.temperatureMedium()).copyWith(
      color: colorCoded ? AppColors.getTemperatureColor(temperature) : null,
    );

    if (animate) {
      return TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: displayTemp),
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeOutCubic,
        builder: (context, value, child) {
          final animText = showUnit
              ? '${value.round()}°${useMetric ? 'C' : 'F'}'
              : '${value.round()}°';
          return Text(animText, style: textStyle);
        },
      );
    }

    return Text(text, style: textStyle);
  }
}

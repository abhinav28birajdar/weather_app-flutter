import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ─── Primary Brand Colors ───
  static const Color primary = Color(0xFF576A8F);
  static const Color primaryDark = Color(0xFFB7BDF7);
  static const Color accent = Color(0xFF8F9AE6);
  static const Color secondary = Color(0xFFB7BDF7);

  // ─── Backgrounds ───
  static const Color backgroundLight = Color(0xFFFFF8DE);
  static const Color backgroundDark = Color(0xFF1E2235);
  static const Color surfaceLight = Color(0xFFF9F6E8);
  static const Color surfaceDark = Color(0xFF2A2F45);

  // ─── Glassmorphism ───
  static const Color glassWhite = Color(0x33FFFFFF);
  static const Color glassDark = Color(0x4D000000);
  static const Color glassBorder = Color(0x1AFFFFFF);
  static const Color glassHighlight = Color(0x0DFFFFFF);

  // ─── Text Colors ───
  static const Color textPrimaryLight = Color(0xFF2E2E2E);
  static const Color textSecondaryLight = Color(0xFF6B7280);
  static const Color textTertiaryLight = Color(0xFFA0A0A0);
  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xFFC7C9D9);
  static const Color textTertiaryDark = Color(0xFF7A7D99);

  // ─── Weather Condition Accents ───
  static const Color sunnyIcon = Color(0xFFFFD700);
  static const Color cloudyIcon = Color(0xFF90A4AE);
  static const Color rainyIcon = Color(0xFF4FC3F7);
  static const Color stormyIcon = Color(0xFF9575CD);
  static const Color snowyIcon = Color(0xFFE0F7FA);
  static const Color mistyIcon = Color(0xFFB0BEC5);

  // ─── Alert Colors (Light Mode) ───
  static const Color alertSuccess = Color(0xFF22C55E);
  static const Color alertWarning = Color(0xFFF59E0B);
  static const Color alertError = Color(0xFFEF4444);
  static const Color alertInfo = Color(0xFF3B82F6);

  // ─── Alert Colors (Dark Mode) ───
  static const Color alertSuccessDark = Color(0xFF4ADE80);
  static const Color alertWarningDark = Color(0xFFFBBF24);
  static const Color alertErrorDark = Color(0xFFF87171);
  static const Color alertInfoDark = Color(0xFF60A5FA);

  // ─── AQI Colors ───
  static const Color aqiGood = Color(0xFF00E400);
  static const Color aqiFair = Color(0xFFFFFF00);
  static const Color aqiModerate = Color(0xFFFF7E00);
  static const Color aqiPoor = Color(0xFFFF0000);
  static const Color aqiVeryPoor = Color(0xFF8F3F97);

  // ─── Card Colors ───
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color cardDark = Color(0xFF32385A);

  // ─── Weather Gradients ───
  static const List<Color> sunnyGradient = [
    Color(0xFF4FACFE),
    Color(0xFF00F2FE),
  ];

  static const List<Color> morningGradient = [
    Color(0xFFFF9A9E),
    Color(0xFFFECFEF),
    Color(0xFFA18CD1),
  ];

  static const List<Color> dayGradient = [
    Color(0xFF00C6FB),
    Color(0xFF005BEA),
  ];

  static const List<Color> afternoonGradient = [
    Color(0xFFF6D365),
    Color(0xFFFDA085),
  ];

  static const List<Color> eveningGradient = [
    Color(0xFF662D8C),
    Color(0xFF2B0F77),
  ];

  static const List<Color> nightGradient = [
    Color(0xFF0F2027),
    Color(0xFF203A43),
    Color(0xFF2C5364),
  ];

  static const List<Color> rainyGradient = [
    Color(0xFF373B44),
    Color(0xFF4286F4),
  ];

  static const List<Color> stormyGradient = [
    Color(0xFF141E30),
    Color(0xFF243B55),
  ];

  static const List<Color> snowyGradient = [
    Color(0xFFE6DADA),
    Color(0xFF274046),
  ];

  static const List<Color> cloudyGradient = [
    Color(0xFFBDC3C7),
    Color(0xFF2C3E50),
  ];

  static const List<Color> mistyGradient = [
    Color(0xFF606C88),
    Color(0xFF3F4C6B),
  ];

  /// Returns gradient colors based on weather condition and time of day
  static List<Color> getWeatherGradient({
    required String condition,
    required DateTime time,
  }) {
    final condLower = condition.toLowerCase();
    final hour = time.hour;

    // Weather condition takes priority
    if (condLower.contains('thunder') || condLower.contains('storm')) {
      return stormyGradient;
    }
    if (condLower.contains('rain') || condLower.contains('drizzle')) {
      return rainyGradient;
    }
    if (condLower.contains('snow')) {
      return snowyGradient;
    }
    if (condLower.contains('mist') ||
        condLower.contains('fog') ||
        condLower.contains('haze')) {
      return mistyGradient;
    }
    if (condLower.contains('cloud') || condLower.contains('overcast')) {
      return cloudyGradient;
    }

    // Time-based gradient for clear/sunny weather
    if (hour >= 5 && hour < 8) return morningGradient;
    if (hour >= 8 && hour < 12) return dayGradient;
    if (hour >= 12 && hour < 16) return afternoonGradient;
    if (hour >= 16 && hour < 19) return eveningGradient;
    return nightGradient;
  }

  /// Returns a color for the given AQI index
  static Color getAqiColor(int aqi) {
    switch (aqi) {
      case 1:
        return aqiGood;
      case 2:
        return aqiFair;
      case 3:
        return aqiModerate;
      case 4:
        return aqiPoor;
      case 5:
        return aqiVeryPoor;
      default:
        return Colors.grey;
    }
  }

  /// Returns a color for the UV index
  static Color getUvColor(double uvIndex) {
    if (uvIndex <= 2) return aqiGood;
    if (uvIndex <= 5) return aqiFair;
    if (uvIndex <= 7) return alertWarning;
    if (uvIndex <= 10) return alertError;
    return aqiVeryPoor;
  }

  /// Returns temperature color
  static Color getTemperatureColor(double temp) {
    if (temp <= -10) return const Color(0xFF7B68EE);
    if (temp <= 0) return const Color(0xFF4FC3F7);
    if (temp <= 10) return const Color(0xFF81D4FA);
    if (temp <= 20) return const Color(0xFF66BB6A);
    if (temp <= 30) return const Color(0xFFFFB74D);
    if (temp <= 40) return const Color(0xFFFF7043);
    return const Color(0xFFEF5350);
  }
}

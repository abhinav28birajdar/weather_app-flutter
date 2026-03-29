class WeatherUtils {
  WeatherUtils._();

  /// Convert Celsius to Fahrenheit
  static double celsiusToFahrenheit(double celsius) => celsius * 9 / 5 + 32;

  /// Convert Fahrenheit to Celsius
  static double fahrenheitToCelsius(double fahrenheit) =>
      (fahrenheit - 32) * 5 / 9;

  /// Convert m/s to km/h
  static double msToKmh(double ms) => ms * 3.6;

  /// Convert m/s to mph
  static double msToMph(double ms) => ms * 2.237;

  /// Convert hPa to inHg
  static double hpaToInHg(double hpa) => hpa * 0.02953;

  /// Convert hPa to mmHg
  static double hpaToMmHg(double hpa) => hpa * 0.75006;

  /// Format temperature with unit
  static String formatTemperature(double temp, {bool useMetric = true}) {
    final value = useMetric ? temp : celsiusToFahrenheit(temp);
    return '${value.round()}°${useMetric ? 'C' : 'F'}';
  }

  /// Format temperature without unit symbol
  static String formatTempValue(double temp, {bool useMetric = true}) {
    final value = useMetric ? temp : celsiusToFahrenheit(temp);
    return '${value.round()}°';
  }

  /// Format wind speed with unit
  static String formatWindSpeed(double speedMs, {String unit = 'km/h'}) {
    double value;
    switch (unit) {
      case 'mph':
        value = msToMph(speedMs);
        break;
      case 'm/s':
        value = speedMs;
        break;
      case 'km/h':
      default:
        value = msToKmh(speedMs);
    }
    return '${value.round()} $unit';
  }

  /// Format pressure with unit
  static String formatPressure(double hpa, {String unit = 'hPa'}) {
    double value;
    switch (unit) {
      case 'inHg':
        value = hpaToInHg(hpa);
        return '${value.toStringAsFixed(2)} $unit';
      case 'mmHg':
        value = hpaToMmHg(hpa);
        return '${value.round()} $unit';
      case 'hPa':
      default:
        return '${hpa.round()} $unit';
    }
  }

  /// Format visibility
  static String formatVisibility(double meters) {
    if (meters >= 1000) {
      return '${(meters / 1000).toStringAsFixed(1)} km';
    }
    return '${meters.round()} m';
  }

  /// Get wind direction name from degrees
  static String getWindDirection(int degrees) {
    const directions = [
      'N',
      'NNE',
      'NE',
      'ENE',
      'E',
      'ESE',
      'SE',
      'SSE',
      'S',
      'SSW',
      'SW',
      'WSW',
      'W',
      'WNW',
      'NW',
      'NNW',
    ];
    final index = ((degrees / 22.5) + 0.5).toInt() % 16;
    return directions[index];
  }

  /// Get UV index level description
  static String getUvLevel(double uvIndex) {
    if (uvIndex <= 2) return 'Low';
    if (uvIndex <= 5) return 'Moderate';
    if (uvIndex <= 7) return 'High';
    if (uvIndex <= 10) return 'Very High';
    return 'Extreme';
  }

  /// Get AQI description
  static String getAqiDescription(int aqi) {
    switch (aqi) {
      case 1:
        return 'Good';
      case 2:
        return 'Fair';
      case 3:
        return 'Moderate';
      case 4:
        return 'Poor';
      case 5:
        return 'Very Poor';
      default:
        return 'Unknown';
    }
  }

  /// Get health recommendation based on AQI
  static String getAqiRecommendation(int aqi) {
    switch (aqi) {
      case 1:
        return 'Air quality is satisfactory. Enjoy outdoor activities!';
      case 2:
        return 'Air quality is acceptable. Sensitive people should consider reducing outdoor activities.';
      case 3:
        return 'Sensitive groups may experience health effects. Consider wearing a mask outdoors.';
      case 4:
        return 'Health alert! Everyone may experience health effects. Limit outdoor activities.';
      case 5:
        return 'Health warning! Emergency conditions. Avoid all outdoor activities.';
      default:
        return 'Air quality data unavailable.';
    }
  }

  /// Get humidity description
  static String getHumidityDescription(int humidity) {
    if (humidity < 30) return 'Dry';
    if (humidity < 60) return 'Comfortable';
    if (humidity < 80) return 'Humid';
    return 'Very Humid';
  }
}

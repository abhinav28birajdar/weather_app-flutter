import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstants {
  ApiConstants._();

  static String get apiKey => dotenv.env['OPENWEATHER_API_KEY'] ?? '';

  static const String baseUrl = 'https://api.openweathermap.org/data/2.5';
  static const String geoUrl = 'https://api.openweathermap.org/geo/1.0';
  static const String iconBaseUrl = 'https://openweathermap.org/img/wn';

  // ─── Endpoints ───
  static const String currentWeather = '/weather';
  static const String forecast = '/forecast';
  static const String airPollution = '/air_pollution';
  static const String directGeocoding = '/direct';
  static const String reverseGeocoding = '/reverse';

  /// Build icon URL for given icon code
  static String getIconUrl(String iconCode, {int size = 4}) =>
      '$iconBaseUrl/$iconCode@${size}x.png';
}

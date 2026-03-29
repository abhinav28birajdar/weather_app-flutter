import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/app_constants.dart';
import '../../core/error/exceptions.dart';
import '../models/weather_model.dart';
import '../models/forecast_model.dart';
import '../models/location_model.dart';

/// Local data source for caching weather data
abstract class WeatherLocalDataSource {
  Future<WeatherModel> getCachedWeather(double lat, double lon);
  Future<void> cacheWeather(WeatherModel weather);
  Future<ForecastResponseModel> getCachedForecast(double lat, double lon);
  Future<void> cacheForecast(
      ForecastResponseModel forecast, double lat, double lon);
  Future<List<LocationModel>> getSavedLocations();
  Future<void> saveLocation(LocationModel location);
  Future<void> deleteLocation(LocationModel location);
  Future<List<String>> getSearchHistory();
  Future<void> addSearchQuery(String query);
  Future<void> clearSearchHistory();
  Future<void> clearCache();
}

class WeatherLocalDataSourceImpl implements WeatherLocalDataSource {
  final SharedPreferences prefs;

  static const String _weatherCacheKey = 'cached_weather_';
  static const String _weatherCacheTimeKey = 'cached_weather_time_';
  static const String _forecastCacheKey = 'cached_forecast_';
  static const String _forecastCacheTimeKey = 'cached_forecast_time_';
  static const String _savedLocationsKey = 'saved_locations';
  static const String _searchHistoryKey = 'search_history';

  WeatherLocalDataSourceImpl({required this.prefs});

  String _locationKey(double lat, double lon) =>
      '${lat.toStringAsFixed(2)}_${lon.toStringAsFixed(2)}';

  @override
  Future<WeatherModel> getCachedWeather(double lat, double lon) async {
    final key = _locationKey(lat, lon);
    final jsonStr = prefs.getString('$_weatherCacheKey$key');
    final timeStr = prefs.getInt('$_weatherCacheTimeKey$key');

    if (jsonStr == null || timeStr == null) {
      throw const CacheException(message: 'No cached weather data');
    }

    // Check if cache is expired
    final cachedTime = DateTime.fromMillisecondsSinceEpoch(timeStr);
    if (DateTime.now().difference(cachedTime) >
        AppConstants.weatherCacheExpiry) {
      throw const CacheException(message: 'Weather cache expired');
    }

    final json = jsonDecode(jsonStr) as Map<String, dynamic>;
    return WeatherModel.fromCacheJson(json);
  }

  @override
  Future<void> cacheWeather(WeatherModel weather) async {
    final key = _locationKey(weather.lat, weather.lon);
    await prefs.setString(
        '$_weatherCacheKey$key', jsonEncode(weather.toJson()));
    await prefs.setInt(
        '$_weatherCacheTimeKey$key', DateTime.now().millisecondsSinceEpoch);
  }

  @override
  Future<ForecastResponseModel> getCachedForecast(
      double lat, double lon) async {
    final key = _locationKey(lat, lon);
    final jsonStr = prefs.getString('$_forecastCacheKey$key');
    final timeStr = prefs.getInt('$_forecastCacheTimeKey$key');

    if (jsonStr == null || timeStr == null) {
      throw const CacheException(message: 'No cached forecast data');
    }

    final cachedTime = DateTime.fromMillisecondsSinceEpoch(timeStr);
    if (DateTime.now().difference(cachedTime) >
        AppConstants.forecastCacheExpiry) {
      throw const CacheException(message: 'Forecast cache expired');
    }

    final data = jsonDecode(jsonStr) as Map<String, dynamic>;
    final forecasts = (data['forecasts'] as List)
        .map((f) => ForecastModel.fromCacheJson(f as Map<String, dynamic>))
        .toList();

    return ForecastResponseModel(
      forecasts: forecasts,
      cityName: data['city_name'] as String,
    );
  }

  @override
  Future<void> cacheForecast(
      ForecastResponseModel forecast, double lat, double lon) async {
    final key = _locationKey(lat, lon);
    final data = {
      'city_name': forecast.cityName,
      'forecasts': forecast.forecasts.map((f) => f.toJson()).toList(),
    };
    await prefs.setString('$_forecastCacheKey$key', jsonEncode(data));
    await prefs.setInt(
        '$_forecastCacheTimeKey$key', DateTime.now().millisecondsSinceEpoch);
  }

  @override
  Future<List<LocationModel>> getSavedLocations() async {
    final jsonStr = prefs.getString(_savedLocationsKey);
    if (jsonStr == null) return [];

    final List data = jsonDecode(jsonStr);
    return data
        .map((json) => LocationModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> saveLocation(LocationModel location) async {
    final locations = await getSavedLocations();

    // Check for duplicates
    final existingIndex = locations.indexWhere((l) =>
        l.lat.toStringAsFixed(2) == location.lat.toStringAsFixed(2) &&
        l.lon.toStringAsFixed(2) == location.lon.toStringAsFixed(2));

    if (existingIndex >= 0) {
      locations[existingIndex] = location;
    } else {
      if (locations.length >= AppConstants.maxCachedLocations) {
        locations.removeLast();
      }
      locations.add(location);
    }

    await prefs.setString(
      _savedLocationsKey,
      jsonEncode(
          locations.map((l) => LocationModel.fromEntity(l).toJson()).toList()),
    );
  }

  @override
  Future<void> deleteLocation(LocationModel location) async {
    final locations = await getSavedLocations();
    locations.removeWhere((l) =>
        l.lat.toStringAsFixed(2) == location.lat.toStringAsFixed(2) &&
        l.lon.toStringAsFixed(2) == location.lon.toStringAsFixed(2));

    await prefs.setString(
      _savedLocationsKey,
      jsonEncode(
          locations.map((l) => LocationModel.fromEntity(l).toJson()).toList()),
    );
  }

  @override
  Future<List<String>> getSearchHistory() async {
    return prefs.getStringList(_searchHistoryKey) ?? [];
  }

  @override
  Future<void> addSearchQuery(String query) async {
    final history = await getSearchHistory();
    history.remove(query); // Remove if exists
    history.insert(0, query); // Add to front
    if (history.length > AppConstants.maxSearchHistory) {
      history.removeLast();
    }
    await prefs.setStringList(_searchHistoryKey, history);
  }

  @override
  Future<void> clearSearchHistory() async {
    await prefs.remove(_searchHistoryKey);
  }

  @override
  Future<void> clearCache() async {
    final keys = prefs.getKeys().where((key) =>
        key.startsWith(_weatherCacheKey) ||
        key.startsWith(_weatherCacheTimeKey) ||
        key.startsWith(_forecastCacheKey) ||
        key.startsWith(_forecastCacheTimeKey));
    for (final key in keys) {
      await prefs.remove(key);
    }
  }
}

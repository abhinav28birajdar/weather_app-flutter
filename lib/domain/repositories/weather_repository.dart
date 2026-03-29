import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../entities/weather_entity.dart';
import '../entities/forecast_entity.dart';
import '../entities/location_entity.dart';
import '../entities/air_quality_entity.dart';

/// Abstract repository contract for weather data
abstract class WeatherRepository {
  /// Get current weather for coordinates
  Future<Either<Failure, WeatherEntity>> getCurrentWeather(
      double lat, double lon);

  /// Get current weather by city name
  Future<Either<Failure, WeatherEntity>> getCurrentWeatherByCity(
      String cityName);

  /// Get forecast for coordinates
  Future<Either<Failure, ForecastResponseEntity>> getForecast(
      double lat, double lon);

  /// Get air quality for coordinates
  Future<Either<Failure, AirQualityEntity>> getAirQuality(
      double lat, double lon);

  /// Search locations by query
  Future<Either<Failure, List<LocationEntity>>> searchLocations(String query);

  /// Get saved/favorite locations
  Future<Either<Failure, List<LocationEntity>>> getSavedLocations();

  /// Save a location to favorites
  Future<Either<Failure, void>> saveLocation(LocationEntity location);

  /// Remove a saved location
  Future<Either<Failure, void>> deleteLocation(LocationEntity location);

  /// Get the last cached weather data
  Future<Either<Failure, WeatherEntity>> getCachedWeather(
      double lat, double lon);

  /// Get the last cached forecast data
  Future<Either<Failure, ForecastResponseEntity>> getCachedForecast(
      double lat, double lon);
}

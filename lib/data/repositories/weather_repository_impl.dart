import 'package:dartz/dartz.dart';
import '../../core/error/exceptions.dart';
import '../../core/error/failures.dart';
import '../../core/services/connectivity_service.dart';
import '../../domain/entities/air_quality_entity.dart';
import '../../domain/entities/forecast_entity.dart';
import '../../domain/entities/location_entity.dart';
import '../../domain/entities/weather_entity.dart';
import '../../domain/repositories/weather_repository.dart';
import '../datasources/weather_remote_datasource.dart';
import '../datasources/weather_local_datasource.dart';
import '../models/location_model.dart';

/// Implementation of [WeatherRepository] combining remote and local sources
class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherRemoteDataSource remoteDataSource;
  final WeatherLocalDataSource localDataSource;
  final ConnectivityService connectivityService;

  WeatherRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.connectivityService,
  });

  @override
  Future<Either<Failure, WeatherEntity>> getCurrentWeather(
      double lat, double lon) async {
    if (await connectivityService.isConnected) {
      try {
        final weather = await remoteDataSource.getCurrentWeather(lat, lon);
        await localDataSource.cacheWeather(weather);
        return Right(weather);
      } on ServerException catch (e) {
        // Try cache fallback
        return _getCachedWeatherFallback(lat, lon, e.message);
      }
    } else {
      return _getCachedWeatherFallback(lat, lon, 'No internet connection');
    }
  }

  Future<Either<Failure, WeatherEntity>> _getCachedWeatherFallback(
      double lat, double lon, String originalError) async {
    try {
      final cached = await localDataSource.getCachedWeather(lat, lon);
      return Right(cached);
    } on CacheException {
      return Left(ServerFailure(message: originalError));
    }
  }

  @override
  Future<Either<Failure, WeatherEntity>> getCurrentWeatherByCity(
      String cityName) async {
    if (await connectivityService.isConnected) {
      try {
        final weather =
            await remoteDataSource.getCurrentWeatherByCity(cityName);
        await localDataSource.cacheWeather(weather);
        return Right(weather);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return const Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, ForecastResponseEntity>> getForecast(
      double lat, double lon) async {
    if (await connectivityService.isConnected) {
      try {
        final forecast = await remoteDataSource.getForecast(lat, lon);
        await localDataSource.cacheForecast(forecast, lat, lon);
        return Right(forecast.toEntity());
      } on ServerException catch (e) {
        return _getCachedForecastFallback(lat, lon, e.message);
      }
    } else {
      return _getCachedForecastFallback(lat, lon, 'No internet connection');
    }
  }

  Future<Either<Failure, ForecastResponseEntity>> _getCachedForecastFallback(
      double lat, double lon, String originalError) async {
    try {
      final cached = await localDataSource.getCachedForecast(lat, lon);
      return Right(cached.toEntity());
    } on CacheException {
      return Left(ServerFailure(message: originalError));
    }
  }

  @override
  Future<Either<Failure, AirQualityEntity>> getAirQuality(
      double lat, double lon) async {
    if (await connectivityService.isConnected) {
      try {
        final airQuality = await remoteDataSource.getAirQuality(lat, lon);
        return Right(airQuality);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return const Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, List<LocationEntity>>> searchLocations(
      String query) async {
    if (await connectivityService.isConnected) {
      try {
        final results = await remoteDataSource.searchLocations(query);
        await localDataSource.addSearchQuery(query);
        return Right(results);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return const Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, List<LocationEntity>>> getSavedLocations() async {
    try {
      final locations = await localDataSource.getSavedLocations();
      return Right(locations);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, void>> saveLocation(LocationEntity location) async {
    try {
      await localDataSource.saveLocation(LocationModel.fromEntity(location));
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, void>> deleteLocation(LocationEntity location) async {
    try {
      await localDataSource.deleteLocation(LocationModel.fromEntity(location));
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, WeatherEntity>> getCachedWeather(
      double lat, double lon) async {
    try {
      final cached = await localDataSource.getCachedWeather(lat, lon);
      return Right(cached);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, ForecastResponseEntity>> getCachedForecast(
      double lat, double lon) async {
    try {
      final cached = await localDataSource.getCachedForecast(lat, lon);
      return Right(cached.toEntity());
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    }
  }
}

import 'package:dio/dio.dart';
import '../../core/constants/api_constants.dart';
import '../../core/error/exceptions.dart';
import '../models/weather_model.dart';
import '../models/forecast_model.dart';
import '../models/location_model.dart';
import '../models/air_quality_model.dart';

/// Remote data source for fetching weather data from OpenWeatherMap API
abstract class WeatherRemoteDataSource {
  Future<WeatherModel> getCurrentWeather(double lat, double lon);
  Future<WeatherModel> getCurrentWeatherByCity(String cityName);
  Future<ForecastResponseModel> getForecast(double lat, double lon);
  Future<AirQualityModel> getAirQuality(double lat, double lon);
  Future<List<LocationModel>> searchLocations(String query);
}

class WeatherRemoteDataSourceImpl implements WeatherRemoteDataSource {
  final Dio dio;

  WeatherRemoteDataSourceImpl({required this.dio});

  @override
  Future<WeatherModel> getCurrentWeather(double lat, double lon) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}${ApiConstants.currentWeather}',
        queryParameters: {
          'lat': lat,
          'lon': lon,
          'appid': ApiConstants.apiKey,
          'units': 'metric',
        },
      );

      if (response.statusCode == 200) {
        return WeatherModel.fromJson(response.data);
      } else {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to get weather',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      throw ServerException(
        message: _getDioErrorMessage(e),
        statusCode: e.response?.statusCode,
      );
    }
  }

  @override
  Future<WeatherModel> getCurrentWeatherByCity(String cityName) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}${ApiConstants.currentWeather}',
        queryParameters: {
          'q': cityName,
          'appid': ApiConstants.apiKey,
          'units': 'metric',
        },
      );

      if (response.statusCode == 200) {
        return WeatherModel.fromJson(response.data);
      } else {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to get weather',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      throw ServerException(
        message: _getDioErrorMessage(e),
        statusCode: e.response?.statusCode,
      );
    }
  }

  @override
  Future<ForecastResponseModel> getForecast(double lat, double lon) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}${ApiConstants.forecast}',
        queryParameters: {
          'lat': lat,
          'lon': lon,
          'appid': ApiConstants.apiKey,
          'units': 'metric',
        },
      );

      if (response.statusCode == 200) {
        return ForecastResponseModel.fromJson(response.data);
      } else {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to get forecast',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      throw ServerException(
        message: _getDioErrorMessage(e),
        statusCode: e.response?.statusCode,
      );
    }
  }

  @override
  Future<AirQualityModel> getAirQuality(double lat, double lon) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}${ApiConstants.airPollution}',
        queryParameters: {
          'lat': lat,
          'lon': lon,
          'appid': ApiConstants.apiKey,
        },
      );

      if (response.statusCode == 200) {
        return AirQualityModel.fromJson(response.data);
      } else {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to get air quality',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      throw ServerException(
        message: _getDioErrorMessage(e),
        statusCode: e.response?.statusCode,
      );
    }
  }

  @override
  Future<List<LocationModel>> searchLocations(String query) async {
    try {
      final response = await dio.get(
        '${ApiConstants.geoUrl}${ApiConstants.directGeocoding}',
        queryParameters: {
          'q': query,
          'limit': 5,
          'appid': ApiConstants.apiKey,
        },
      );

      if (response.statusCode == 200) {
        final List data = response.data;
        return data
            .map((json) =>
                LocationModel.fromGeocodingJson(json as Map<String, dynamic>))
            .toList();
      } else {
        throw const ServerException(message: 'Failed to search locations');
      }
    } on DioException catch (e) {
      throw ServerException(
        message: _getDioErrorMessage(e),
        statusCode: e.response?.statusCode,
      );
    }
  }

  String _getDioErrorMessage(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return 'Connection timeout';
      case DioExceptionType.sendTimeout:
        return 'Send timeout';
      case DioExceptionType.receiveTimeout:
        return 'Receive timeout';
      case DioExceptionType.connectionError:
        return 'No internet connection';
      case DioExceptionType.badResponse:
        final data = e.response?.data;
        if (data is Map) {
          return data['message'] ?? 'Server error';
        }
        return 'Server error: ${e.response?.statusCode}';
      default:
        return 'Network error: ${e.message}';
    }
  }
}

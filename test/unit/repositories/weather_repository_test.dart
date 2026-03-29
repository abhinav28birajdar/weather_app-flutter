import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:weather_app/core/error/exceptions.dart';
import 'package:weather_app/core/error/failures.dart';
import 'package:weather_app/data/models/weather_model.dart';
import 'package:weather_app/data/repositories/weather_repository_impl.dart';

import '../../mocks/mock_classes.dart';

void main() {
  late WeatherRepositoryImpl repository;
  late MockWeatherRemoteDataSource mockRemoteDataSource;
  late MockWeatherLocalDataSource mockLocalDataSource;
  late MockConnectivityService mockConnectivityService;

  setUp(() {
    mockRemoteDataSource = MockWeatherRemoteDataSource();
    mockLocalDataSource = MockWeatherLocalDataSource();
    mockConnectivityService = MockConnectivityService();

    repository = WeatherRepositoryImpl(
      remoteDataSource: mockRemoteDataSource,
      localDataSource: mockLocalDataSource,
      connectivityService: mockConnectivityService,
    );
  });

  group('getCurrentWeather', () {
    const lat = 51.5074;
    const lon = -0.1278;

    test(
      'should return weather data when remote call is successful',
      () async {
        // Arrange
        when(() => mockConnectivityService.isConnected)
            .thenAnswer((_) async => true);
        when(() => mockRemoteDataSource.getCurrentWeather(lat, lon))
            .thenAnswer((_) async => WeatherModel(
                  temperature: 25.0,
                  tempMin: 20.0,
                  tempMax: 30.0,
                  feelsLike: 27.0,
                  humidity: 60,
                  pressure: 1013,
                  windSpeed: 5.5,
                  windDirection: 180,
                  visibility: 10000,
                  cloudiness: 40,
                  uvIndex: 5.0,
                  condition: 'Clear',
                  description: 'clear sky',
                  icon: '01d',
                  cityName: 'London',
                  country: 'GB',
                  lat: lat,
                  lon: lon,
                  lastUpdated: DateTime(2024, 1, 15),
                  sunrise: DateTime(2024, 1, 15, 7, 30),
                  sunset: DateTime(2024, 1, 15, 16, 30),
                ));
        when(() => mockLocalDataSource.cacheWeather(any()))
            .thenAnswer((_) async {});

        // Act
        final result = await repository.getCurrentWeather(lat, lon);

        // Assert
        expect(result.isRight(), true);
        result.fold(
          (failure) => fail('Expected Right but got Left'),
          (weather) {
            expect(weather.cityName, 'London');
            expect(weather.temperature, 25.0);
          },
        );
        verify(() => mockRemoteDataSource.getCurrentWeather(lat, lon))
            .called(1);
      },
    );

    test(
      'should return cached data when offline',
      () async {
        // Arrange
        when(() => mockConnectivityService.isConnected)
            .thenAnswer((_) async => false);
        when(() => mockLocalDataSource.getCachedWeather(lat, lon))
            .thenAnswer((_) async => WeatherModel(
                  temperature: 22.0,
                  tempMin: 18.0,
                  tempMax: 26.0,
                  feelsLike: 24.0,
                  humidity: 55,
                  pressure: 1010,
                  windSpeed: 3.0,
                  windDirection: 160,
                  visibility: 8000,
                  cloudiness: 50,
                  uvIndex: 3.0,
                  condition: 'Clouds',
                  description: 'overcast clouds',
                  icon: '04d',
                  cityName: 'London',
                  country: 'GB',
                  lat: lat,
                  lon: lon,
                  lastUpdated: DateTime(2024, 1, 14),
                  sunrise: DateTime(2024, 1, 14, 7, 30),
                  sunset: DateTime(2024, 1, 14, 16, 30),
                ));

        // Act
        final result = await repository.getCurrentWeather(lat, lon);

        // Assert
        expect(result.isRight(), true);
        verifyNever(() => mockRemoteDataSource.getCurrentWeather(any(), any()));
      },
    );

    test(
      'should return ServerFailure when remote call throws ServerException',
      () async {
        // Arrange
        when(() => mockConnectivityService.isConnected)
            .thenAnswer((_) async => true);
        when(() => mockRemoteDataSource.getCurrentWeather(lat, lon))
            .thenThrow(const ServerException(message: 'Server error'));
        when(() => mockLocalDataSource.getCachedWeather(lat, lon))
            .thenThrow(const CacheException(message: 'No cache'));

        // Act
        final result = await repository.getCurrentWeather(lat, lon);

        // Assert
        expect(result.isLeft(), true);
        result.fold(
          (failure) => expect(failure, isA<ServerFailure>()),
          (_) => fail('Expected Left but got Right'),
        );
      },
    );
  });
}

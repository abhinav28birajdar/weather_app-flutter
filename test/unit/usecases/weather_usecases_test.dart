import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:weather_app/core/error/failures.dart';
import 'package:weather_app/domain/usecases/get_current_weather.dart';
import 'package:weather_app/domain/usecases/search_location.dart';

import '../../mocks/mock_classes.dart';
import '../../mocks/test_fixtures.dart';

void main() {
  group('GetCurrentWeatherUseCase', () {
    late GetCurrentWeatherUseCase useCase;
    late MockWeatherRepository mockRepository;

    setUp(() {
      mockRepository = MockWeatherRepository();
      useCase = GetCurrentWeatherUseCase(mockRepository);
    });

    test('should return weather from repository', () async {
      when(() => mockRepository.getCurrentWeather(any(), any()))
          .thenAnswer((_) async => Right(TestFixtures.testWeather));

      final result =
          await useCase(const WeatherParams(lat: 51.5074, lon: -0.1278));

      expect(result.isRight(), true);
      result.fold(
        (_) => fail('Expected Right'),
        (weather) => expect(weather.cityName, 'London'),
      );
      verify(() => mockRepository.getCurrentWeather(51.5074, -0.1278))
          .called(1);
    });

    test('should return failure from repository', () async {
      when(() => mockRepository.getCurrentWeather(any(), any()))
          .thenAnswer((_) async => const Left(ServerFailure(message: 'Error')));

      final result =
          await useCase(const WeatherParams(lat: 51.5074, lon: -0.1278));

      expect(result.isLeft(), true);
    });
  });

  group('SearchLocationUseCase', () {
    late SearchLocationUseCase useCase;
    late MockWeatherRepository mockRepository;

    setUp(() {
      mockRepository = MockWeatherRepository();
      useCase = SearchLocationUseCase(mockRepository);
    });

    test('should return locations from repository', () async {
      when(() => mockRepository.searchLocations(any()))
          .thenAnswer((_) async => Right(TestFixtures.testLocations));

      final result = await useCase('London');

      expect(result.isRight(), true);
      result.fold(
        (_) => fail('Expected Right'),
        (locations) => expect(locations.length, 2),
      );
    });
  });
}

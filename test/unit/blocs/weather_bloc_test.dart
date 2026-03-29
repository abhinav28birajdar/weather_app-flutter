import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:weather_app/core/error/failures.dart';
import 'package:weather_app/domain/usecases/get_current_weather.dart';
import 'package:weather_app/presentation/blocs/weather/weather_bloc.dart';
import 'package:weather_app/presentation/blocs/weather/weather_event.dart';
import 'package:weather_app/presentation/blocs/weather/weather_state.dart';

import '../../mocks/mock_classes.dart';
import '../../mocks/test_fixtures.dart';

void main() {
  late WeatherBloc weatherBloc;
  late MockGetCurrentWeatherUseCase mockGetCurrentWeather;

  setUpAll(() {
    registerFallbackValue(const WeatherParams(lat: 0, lon: 0));
  });

  setUp(() {
    mockGetCurrentWeather = MockGetCurrentWeatherUseCase();
    weatherBloc = WeatherBloc(getCurrentWeather: mockGetCurrentWeather);
  });

  tearDown(() {
    weatherBloc.close();
  });

  group('WeatherBloc', () {
    test('initial state is WeatherInitial', () {
      expect(weatherBloc.state, const WeatherInitial());
    });

    blocTest<WeatherBloc, WeatherState>(
      'emits [WeatherLoading, WeatherLoaded] when LoadWeather succeeds',
      build: () {
        when(() => mockGetCurrentWeather(any()))
            .thenAnswer((_) async => Right(TestFixtures.testWeather));
        return weatherBloc;
      },
      act: (bloc) => bloc.add(const LoadWeather(lat: 51.5074, lon: -0.1278)),
      expect: () => [
        const WeatherLoading(),
        isA<WeatherLoaded>()
            .having((s) => s.weather.cityName, 'cityName', 'London')
            .having((s) => s.weather.temperature, 'temperature', 25.0),
      ],
    );

    blocTest<WeatherBloc, WeatherState>(
      'emits [WeatherLoading, WeatherError] when LoadWeather fails',
      build: () {
        when(() => mockGetCurrentWeather(any())).thenAnswer(
            (_) async => const Left(ServerFailure(message: 'Server error')));
        return weatherBloc;
      },
      act: (bloc) => bloc.add(const LoadWeather(lat: 51.5074, lon: -0.1278)),
      expect: () => [
        const WeatherLoading(),
        const WeatherError(message: 'Server error'),
      ],
    );

    blocTest<WeatherBloc, WeatherState>(
      'emits [WeatherLoading, WeatherError] on network failure',
      build: () {
        when(() => mockGetCurrentWeather(any())).thenAnswer((_) async =>
            const Left(NetworkFailure(message: 'No internet connection')));
        return weatherBloc;
      },
      act: (bloc) => bloc.add(const LoadWeather(lat: 51.5074, lon: -0.1278)),
      expect: () => [
        const WeatherLoading(),
        const WeatherError(message: 'No internet connection'),
      ],
    );
  });
}

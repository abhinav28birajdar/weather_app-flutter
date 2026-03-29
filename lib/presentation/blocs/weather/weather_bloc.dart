import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_constants.dart';
import '../../../domain/usecases/get_current_weather.dart';
import 'weather_event.dart';
import 'weather_state.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final GetCurrentWeatherUseCase getCurrentWeather;

  double? _lastLat;
  double? _lastLon;
  Timer? _autoRefreshTimer;

  WeatherBloc({required this.getCurrentWeather})
      : super(const WeatherInitial()) {
    on<LoadWeather>(_onLoadWeather);
    on<RefreshWeather>(_onRefreshWeather);
    on<UpdateLocation>(_onUpdateLocation);
  }

  Future<void> _onLoadWeather(
      LoadWeather event, Emitter<WeatherState> emit) async {
    emit(const WeatherLoading());
    _lastLat = event.lat;
    _lastLon = event.lon;

    final result =
        await getCurrentWeather(WeatherParams(lat: event.lat, lon: event.lon));

    result.fold(
      (failure) => emit(WeatherError(message: failure.message)),
      (weather) {
        emit(WeatherLoaded(weather: weather));
        _startAutoRefresh();
      },
    );
  }

  Future<void> _onRefreshWeather(
      RefreshWeather event, Emitter<WeatherState> emit) async {
    if (_lastLat == null || _lastLon == null) return;

    // Keep current data visible during refresh
    final currentState = state;

    final result =
        await getCurrentWeather(WeatherParams(lat: _lastLat!, lon: _lastLon!));

    result.fold(
      (failure) {
        // If refresh fails but we have data, keep it
        if (currentState is WeatherLoaded) {
          emit(WeatherLoaded(
            weather: currentState.weather,
            isFromCache: true,
          ));
        } else {
          emit(WeatherError(message: failure.message));
        }
      },
      (weather) => emit(WeatherLoaded(weather: weather)),
    );
  }

  Future<void> _onUpdateLocation(
      UpdateLocation event, Emitter<WeatherState> emit) async {
    emit(const WeatherLoading());
    _lastLat = event.lat;
    _lastLon = event.lon;

    final result =
        await getCurrentWeather(WeatherParams(lat: event.lat, lon: event.lon));

    result.fold(
      (failure) => emit(WeatherError(message: failure.message)),
      (weather) => emit(WeatherLoaded(weather: weather)),
    );
  }

  void _startAutoRefresh() {
    _autoRefreshTimer?.cancel();
    _autoRefreshTimer = Timer.periodic(
      AppConstants.autoRefreshInterval,
      (_) => add(const RefreshWeather()),
    );
  }

  @override
  Future<void> close() {
    _autoRefreshTimer?.cancel();
    return super.close();
  }
}

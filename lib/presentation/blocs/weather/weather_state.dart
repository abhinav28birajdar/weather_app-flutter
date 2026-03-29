import 'package:equatable/equatable.dart';
import '../../../domain/entities/weather_entity.dart';

abstract class WeatherState extends Equatable {
  const WeatherState();

  @override
  List<Object?> get props => [];
}

class WeatherInitial extends WeatherState {
  const WeatherInitial();
}

class WeatherLoading extends WeatherState {
  const WeatherLoading();
}

class WeatherLoaded extends WeatherState {
  final WeatherEntity weather;
  final bool isFromCache;

  const WeatherLoaded({
    required this.weather,
    this.isFromCache = false,
  });

  @override
  List<Object?> get props => [weather, isFromCache];
}

class WeatherError extends WeatherState {
  final String message;

  const WeatherError({required this.message});

  @override
  List<Object?> get props => [message];
}

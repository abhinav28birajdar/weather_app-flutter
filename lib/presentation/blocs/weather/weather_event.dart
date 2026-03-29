import 'package:equatable/equatable.dart';

abstract class WeatherEvent extends Equatable {
  const WeatherEvent();

  @override
  List<Object?> get props => [];
}

class LoadWeather extends WeatherEvent {
  final double lat;
  final double lon;

  const LoadWeather({required this.lat, required this.lon});

  @override
  List<Object?> get props => [lat, lon];
}

class LoadWeatherByCity extends WeatherEvent {
  final String cityName;

  const LoadWeatherByCity({required this.cityName});

  @override
  List<Object?> get props => [cityName];
}

class RefreshWeather extends WeatherEvent {
  const RefreshWeather();
}

class UpdateLocation extends WeatherEvent {
  final double lat;
  final double lon;
  final String? cityName;

  const UpdateLocation({
    required this.lat,
    required this.lon,
    this.cityName,
  });

  @override
  List<Object?> get props => [lat, lon, cityName];
}

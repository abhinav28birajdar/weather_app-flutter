import 'package:equatable/equatable.dart';

/// Domain entity for current weather data
class WeatherEntity extends Equatable {
  final double temperature;
  final double tempMin;
  final double tempMax;
  final double feelsLike;
  final int humidity;
  final double pressure;
  final double windSpeed;
  final int windDirection;
  final double visibility;
  final int cloudiness;
  final double uvIndex;
  final String condition;
  final String description;
  final String icon;
  final String cityName;
  final String country;
  final double lat;
  final double lon;
  final DateTime lastUpdated;
  final DateTime sunrise;
  final DateTime sunset;

  const WeatherEntity({
    required this.temperature,
    required this.tempMin,
    required this.tempMax,
    required this.feelsLike,
    required this.humidity,
    required this.pressure,
    required this.windSpeed,
    required this.windDirection,
    required this.visibility,
    required this.cloudiness,
    required this.uvIndex,
    required this.condition,
    required this.description,
    required this.icon,
    required this.cityName,
    required this.country,
    required this.lat,
    required this.lon,
    required this.lastUpdated,
    required this.sunrise,
    required this.sunset,
  });

  bool get isNight {
    final now = DateTime.now();
    return now.isBefore(sunrise) || now.isAfter(sunset);
  }

  @override
  List<Object?> get props => [
        temperature,
        tempMin,
        tempMax,
        feelsLike,
        humidity,
        pressure,
        windSpeed,
        windDirection,
        visibility,
        cloudiness,
        uvIndex,
        condition,
        description,
        icon,
        cityName,
        country,
        lat,
        lon,
        lastUpdated,
        sunrise,
        sunset,
      ];
}

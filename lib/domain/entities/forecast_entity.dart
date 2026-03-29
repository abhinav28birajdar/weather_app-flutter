import 'package:equatable/equatable.dart';

/// Domain entity for a single forecast entry
class ForecastEntity extends Equatable {
  final DateTime dateTime;
  final double temperature;
  final double tempMin;
  final double tempMax;
  final double feelsLike;
  final int humidity;
  final double pressure;
  final double windSpeed;
  final int windDirection;
  final int cloudiness;
  final String condition;
  final String description;
  final String icon;
  final double? precipitationProbability;
  final double? rainVolume;
  final double? snowVolume;

  const ForecastEntity({
    required this.dateTime,
    required this.temperature,
    required this.tempMin,
    required this.tempMax,
    required this.feelsLike,
    required this.humidity,
    required this.pressure,
    required this.windSpeed,
    required this.windDirection,
    required this.cloudiness,
    required this.condition,
    required this.description,
    required this.icon,
    this.precipitationProbability,
    this.rainVolume,
    this.snowVolume,
  });

  @override
  List<Object?> get props => [
        dateTime,
        temperature,
        tempMin,
        tempMax,
        feelsLike,
        humidity,
        pressure,
        windSpeed,
        windDirection,
        cloudiness,
        condition,
        description,
        icon,
        precipitationProbability,
        rainVolume,
        snowVolume,
      ];
}

/// Domain entity for daily forecast (aggregated)
class DailyForecastEntity extends Equatable {
  final DateTime date;
  final double tempMin;
  final double tempMax;
  final String condition;
  final String description;
  final String icon;
  final int humidity;
  final double windSpeed;
  final double? precipitationProbability;
  final List<ForecastEntity> hourlyForecasts;

  const DailyForecastEntity({
    required this.date,
    required this.tempMin,
    required this.tempMax,
    required this.condition,
    required this.description,
    required this.icon,
    required this.humidity,
    required this.windSpeed,
    this.precipitationProbability,
    this.hourlyForecasts = const [],
  });

  @override
  List<Object?> get props => [
        date,
        tempMin,
        tempMax,
        condition,
        description,
        icon,
        humidity,
        windSpeed,
        precipitationProbability,
        hourlyForecasts,
      ];
}

/// Wrapper for forecast response
class ForecastResponseEntity extends Equatable {
  final List<ForecastEntity> hourlyForecasts;
  final List<DailyForecastEntity> dailyForecasts;
  final String cityName;

  const ForecastResponseEntity({
    required this.hourlyForecasts,
    required this.dailyForecasts,
    required this.cityName,
  });

  @override
  List<Object?> get props => [hourlyForecasts, dailyForecasts, cityName];
}

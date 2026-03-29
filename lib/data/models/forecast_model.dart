import '../../domain/entities/forecast_entity.dart';

/// Data model for a single forecast entry
class ForecastModel extends ForecastEntity {
  const ForecastModel({
    required super.dateTime,
    required super.temperature,
    required super.tempMin,
    required super.tempMax,
    required super.feelsLike,
    required super.humidity,
    required super.pressure,
    required super.windSpeed,
    required super.windDirection,
    required super.cloudiness,
    required super.condition,
    required super.description,
    required super.icon,
    super.precipitationProbability,
    super.rainVolume,
    super.snowVolume,
  });

  factory ForecastModel.fromJson(Map<String, dynamic> json) {
    final main = json['main'] as Map<String, dynamic>;
    final weather = (json['weather'] as List)[0] as Map<String, dynamic>;
    final wind = json['wind'] as Map<String, dynamic>? ?? {};
    final clouds = json['clouds'] as Map<String, dynamic>? ?? {};
    final rain = json['rain'] as Map<String, dynamic>?;
    final snow = json['snow'] as Map<String, dynamic>?;

    return ForecastModel(
      dateTime: DateTime.fromMillisecondsSinceEpoch((json['dt'] as int) * 1000),
      temperature: (main['temp'] as num).toDouble(),
      tempMin: (main['temp_min'] as num).toDouble(),
      tempMax: (main['temp_max'] as num).toDouble(),
      feelsLike: (main['feels_like'] as num?)?.toDouble() ?? 0.0,
      humidity: main['humidity'] as int,
      pressure: (main['pressure'] as num).toDouble(),
      windSpeed: (wind['speed'] as num?)?.toDouble() ?? 0.0,
      windDirection: (wind['deg'] as num?)?.toInt() ?? 0,
      cloudiness: (clouds['all'] as num?)?.toInt() ?? 0,
      condition: weather['main'] as String? ?? 'Clear',
      description: weather['description'] as String? ?? '',
      icon: weather['icon'] as String? ?? '01d',
      precipitationProbability: (json['pop'] as num?)?.toDouble(),
      rainVolume: (rain?['3h'] as num?)?.toDouble(),
      snowVolume: (snow?['3h'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date_time': dateTime.millisecondsSinceEpoch,
      'temperature': temperature,
      'temp_min': tempMin,
      'temp_max': tempMax,
      'feels_like': feelsLike,
      'humidity': humidity,
      'pressure': pressure,
      'wind_speed': windSpeed,
      'wind_direction': windDirection,
      'cloudiness': cloudiness,
      'condition': condition,
      'description': description,
      'icon': icon,
      'precipitation_probability': precipitationProbability,
      'rain_volume': rainVolume,
      'snow_volume': snowVolume,
    };
  }

  factory ForecastModel.fromCacheJson(Map<String, dynamic> json) {
    return ForecastModel(
      dateTime: DateTime.fromMillisecondsSinceEpoch(json['date_time'] as int),
      temperature: (json['temperature'] as num).toDouble(),
      tempMin: (json['temp_min'] as num).toDouble(),
      tempMax: (json['temp_max'] as num).toDouble(),
      feelsLike: (json['feels_like'] as num).toDouble(),
      humidity: json['humidity'] as int,
      pressure: (json['pressure'] as num).toDouble(),
      windSpeed: (json['wind_speed'] as num).toDouble(),
      windDirection: json['wind_direction'] as int,
      cloudiness: json['cloudiness'] as int,
      condition: json['condition'] as String,
      description: json['description'] as String,
      icon: json['icon'] as String,
      precipitationProbability:
          (json['precipitation_probability'] as num?)?.toDouble(),
      rainVolume: (json['rain_volume'] as num?)?.toDouble(),
      snowVolume: (json['snow_volume'] as num?)?.toDouble(),
    );
  }
}

/// Data model for forecast response
class ForecastResponseModel {
  final List<ForecastModel> forecasts;
  final String cityName;

  const ForecastResponseModel({
    required this.forecasts,
    required this.cityName,
  });

  factory ForecastResponseModel.fromJson(Map<String, dynamic> json) {
    final list = json['list'] as List;
    final city = json['city'] as Map<String, dynamic>? ?? {};

    return ForecastResponseModel(
      forecasts: list
          .map((item) => ForecastModel.fromJson(item as Map<String, dynamic>))
          .toList(),
      cityName: city['name'] as String? ?? '',
    );
  }

  ForecastResponseEntity toEntity() {
    // Group forecasts by day
    final Map<String, List<ForecastEntity>> grouped = {};
    for (final forecast in forecasts) {
      final key =
          '${forecast.dateTime.year}-${forecast.dateTime.month}-${forecast.dateTime.day}';
      grouped.putIfAbsent(key, () => []).add(forecast);
    }

    final dailyForecasts = grouped.entries.map((entry) {
      final dayForecasts = entry.value;
      final tempMin =
          dayForecasts.map((f) => f.tempMin).reduce((a, b) => a < b ? a : b);
      final tempMax =
          dayForecasts.map((f) => f.tempMax).reduce((a, b) => a > b ? a : b);
      final avgHumidity =
          dayForecasts.map((f) => f.humidity).reduce((a, b) => a + b) ~/
              dayForecasts.length;
      final avgWind =
          dayForecasts.map((f) => f.windSpeed).reduce((a, b) => a + b) /
              dayForecasts.length;
      final maxPrecip = dayForecasts
          .map((f) => f.precipitationProbability ?? 0.0)
          .reduce((a, b) => a > b ? a : b);

      // Use the midday forecast for condition/icon
      final midday = dayForecasts.length > 4
          ? dayForecasts[dayForecasts.length ~/ 2]
          : dayForecasts.first;

      return DailyForecastEntity(
        date: dayForecasts.first.dateTime,
        tempMin: tempMin,
        tempMax: tempMax,
        condition: midday.condition,
        description: midday.description,
        icon: midday.icon,
        humidity: avgHumidity,
        windSpeed: avgWind,
        precipitationProbability: maxPrecip,
        hourlyForecasts: dayForecasts,
      );
    }).toList();

    return ForecastResponseEntity(
      hourlyForecasts: forecasts,
      dailyForecasts: dailyForecasts,
      cityName: cityName,
    );
  }
}

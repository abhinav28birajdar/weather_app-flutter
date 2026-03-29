import '../../domain/entities/weather_entity.dart';

/// Data model for weather, extends domain entity with JSON serialization
class WeatherModel extends WeatherEntity {
  const WeatherModel({
    required super.temperature,
    required super.tempMin,
    required super.tempMax,
    required super.feelsLike,
    required super.humidity,
    required super.pressure,
    required super.windSpeed,
    required super.windDirection,
    required super.visibility,
    required super.cloudiness,
    required super.uvIndex,
    required super.condition,
    required super.description,
    required super.icon,
    required super.cityName,
    required super.country,
    required super.lat,
    required super.lon,
    required super.lastUpdated,
    required super.sunrise,
    required super.sunset,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final main = json['main'] as Map<String, dynamic>;
    final weather = (json['weather'] as List)[0] as Map<String, dynamic>;
    final wind = json['wind'] as Map<String, dynamic>? ?? {};
    final sys = json['sys'] as Map<String, dynamic>? ?? {};
    final clouds = json['clouds'] as Map<String, dynamic>? ?? {};
    final coord = json['coord'] as Map<String, dynamic>? ?? {};

    return WeatherModel(
      temperature: (main['temp'] as num).toDouble(),
      tempMin: (main['temp_min'] as num).toDouble(),
      tempMax: (main['temp_max'] as num).toDouble(),
      feelsLike: (main['feels_like'] as num).toDouble(),
      humidity: main['humidity'] as int,
      pressure: (main['pressure'] as num).toDouble(),
      windSpeed: (wind['speed'] as num?)?.toDouble() ?? 0.0,
      windDirection: (wind['deg'] as num?)?.toInt() ?? 0,
      visibility: ((json['visibility'] as num?) ?? 10000).toDouble(),
      cloudiness: (clouds['all'] as num?)?.toInt() ?? 0,
      uvIndex: 0.0,
      condition: weather['main'] as String? ?? 'Clear',
      description: weather['description'] as String? ?? '',
      icon: weather['icon'] as String? ?? '01d',
      cityName: json['name'] as String? ?? '',
      country: (sys['country'] as String?) ?? '',
      lat: (coord['lat'] as num?)?.toDouble() ?? 0.0,
      lon: (coord['lon'] as num?)?.toDouble() ?? 0.0,
      lastUpdated: DateTime.now(),
      sunrise: DateTime.fromMillisecondsSinceEpoch(
          ((sys['sunrise'] as int?) ?? 0) * 1000),
      sunset: DateTime.fromMillisecondsSinceEpoch(
          ((sys['sunset'] as int?) ?? 0) * 1000),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'temperature': temperature,
      'temp_min': tempMin,
      'temp_max': tempMax,
      'feels_like': feelsLike,
      'humidity': humidity,
      'pressure': pressure,
      'wind_speed': windSpeed,
      'wind_direction': windDirection,
      'visibility': visibility,
      'cloudiness': cloudiness,
      'uv_index': uvIndex,
      'condition': condition,
      'description': description,
      'icon': icon,
      'city_name': cityName,
      'country': country,
      'lat': lat,
      'lon': lon,
      'last_updated': lastUpdated.millisecondsSinceEpoch,
      'sunrise': sunrise.millisecondsSinceEpoch,
      'sunset': sunset.millisecondsSinceEpoch,
    };
  }

  factory WeatherModel.fromCacheJson(Map<String, dynamic> json) {
    return WeatherModel(
      temperature: (json['temperature'] as num).toDouble(),
      tempMin: (json['temp_min'] as num).toDouble(),
      tempMax: (json['temp_max'] as num).toDouble(),
      feelsLike: (json['feels_like'] as num).toDouble(),
      humidity: json['humidity'] as int,
      pressure: (json['pressure'] as num).toDouble(),
      windSpeed: (json['wind_speed'] as num).toDouble(),
      windDirection: json['wind_direction'] as int,
      visibility: (json['visibility'] as num).toDouble(),
      cloudiness: json['cloudiness'] as int,
      uvIndex: (json['uv_index'] as num).toDouble(),
      condition: json['condition'] as String,
      description: json['description'] as String,
      icon: json['icon'] as String,
      cityName: json['city_name'] as String,
      country: json['country'] as String,
      lat: (json['lat'] as num).toDouble(),
      lon: (json['lon'] as num).toDouble(),
      lastUpdated:
          DateTime.fromMillisecondsSinceEpoch(json['last_updated'] as int),
      sunrise: DateTime.fromMillisecondsSinceEpoch(json['sunrise'] as int),
      sunset: DateTime.fromMillisecondsSinceEpoch(json['sunset'] as int),
    );
  }

  WeatherEntity toEntity() => WeatherEntity(
        temperature: temperature,
        tempMin: tempMin,
        tempMax: tempMax,
        feelsLike: feelsLike,
        humidity: humidity,
        pressure: pressure,
        windSpeed: windSpeed,
        windDirection: windDirection,
        visibility: visibility,
        cloudiness: cloudiness,
        uvIndex: uvIndex,
        condition: condition,
        description: description,
        icon: icon,
        cityName: cityName,
        country: country,
        lat: lat,
        lon: lon,
        lastUpdated: lastUpdated,
        sunrise: sunrise,
        sunset: sunset,
      );
}

import '../../domain/entities/air_quality_entity.dart';

/// Data model for air quality
class AirQualityModel extends AirQualityEntity {
  const AirQualityModel({
    required super.aqi,
    required super.co,
    required super.no,
    required super.no2,
    required super.o3,
    required super.so2,
    required super.pm2_5,
    required super.pm10,
    required super.nh3,
    required super.dateTime,
  });

  factory AirQualityModel.fromJson(Map<String, dynamic> json) {
    final list = json['list'] as List;
    if (list.isEmpty) {
      throw ArgumentError('No air quality data available');
    }

    final data = list.first as Map<String, dynamic>;
    final main = data['main'] as Map<String, dynamic>;
    final components = data['components'] as Map<String, dynamic>;

    return AirQualityModel(
      aqi: main['aqi'] as int,
      co: (components['co'] as num).toDouble(),
      no: (components['no'] as num).toDouble(),
      no2: (components['no2'] as num).toDouble(),
      o3: (components['o3'] as num).toDouble(),
      so2: (components['so2'] as num).toDouble(),
      pm2_5: (components['pm2_5'] as num).toDouble(),
      pm10: (components['pm10'] as num).toDouble(),
      nh3: (components['nh3'] as num).toDouble(),
      dateTime: DateTime.fromMillisecondsSinceEpoch((data['dt'] as int) * 1000),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'aqi': aqi,
      'co': co,
      'no': no,
      'no2': no2,
      'o3': o3,
      'so2': so2,
      'pm2_5': pm2_5,
      'pm10': pm10,
      'nh3': nh3,
      'date_time': dateTime.millisecondsSinceEpoch,
    };
  }
}

import 'package:equatable/equatable.dart';

/// Domain entity for air quality data
class AirQualityEntity extends Equatable {
  final int aqi;
  final double co;
  final double no;
  final double no2;
  final double o3;
  final double so2;
  final double pm2_5;
  final double pm10;
  final double nh3;
  final DateTime dateTime;

  const AirQualityEntity({
    required this.aqi,
    required this.co,
    required this.no,
    required this.no2,
    required this.o3,
    required this.so2,
    required this.pm2_5,
    required this.pm10,
    required this.nh3,
    required this.dateTime,
  });

  String get qualityDescription {
    switch (aqi) {
      case 1:
        return 'Good';
      case 2:
        return 'Fair';
      case 3:
        return 'Moderate';
      case 4:
        return 'Poor';
      case 5:
        return 'Very Poor';
      default:
        return 'Unknown';
    }
  }

  @override
  List<Object?> get props =>
      [aqi, co, no, no2, o3, so2, pm2_5, pm10, nh3, dateTime];
}

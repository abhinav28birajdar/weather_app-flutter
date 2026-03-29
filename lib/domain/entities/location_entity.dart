import 'package:equatable/equatable.dart';

/// Domain entity for location data
class LocationEntity extends Equatable {
  final String name;
  final double lat;
  final double lon;
  final String? country;
  final String? state;
  final bool isFavorite;
  final DateTime? lastUpdated;

  const LocationEntity({
    required this.name,
    required this.lat,
    required this.lon,
    this.country,
    this.state,
    this.isFavorite = false,
    this.lastUpdated,
  });

  LocationEntity copyWith({
    String? name,
    double? lat,
    double? lon,
    String? country,
    String? state,
    bool? isFavorite,
    DateTime? lastUpdated,
  }) {
    return LocationEntity(
      name: name ?? this.name,
      lat: lat ?? this.lat,
      lon: lon ?? this.lon,
      country: country ?? this.country,
      state: state ?? this.state,
      isFavorite: isFavorite ?? this.isFavorite,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  String get displayName {
    if (country != null && country!.isNotEmpty) {
      if (state != null && state!.isNotEmpty) {
        return '$name, $state, $country';
      }
      return '$name, $country';
    }
    return name;
  }

  @override
  List<Object?> get props =>
      [name, lat, lon, country, state, isFavorite, lastUpdated];
}

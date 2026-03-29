import '../../domain/entities/location_entity.dart';

/// Data model for location
class LocationModel extends LocationEntity {
  const LocationModel({
    required super.name,
    required super.lat,
    required super.lon,
    super.country,
    super.state,
    super.isFavorite,
    super.lastUpdated,
  });

  factory LocationModel.fromGeocodingJson(Map<String, dynamic> json) {
    return LocationModel(
      name: json['name'] as String? ?? '',
      lat: (json['lat'] as num).toDouble(),
      lon: (json['lon'] as num).toDouble(),
      country: json['country'] as String?,
      state: json['state'] as String?,
    );
  }

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      name: json['name'] as String,
      lat: (json['lat'] as num).toDouble(),
      lon: (json['lon'] as num).toDouble(),
      country: json['country'] as String?,
      state: json['state'] as String?,
      isFavorite: json['is_favorite'] as bool? ?? false,
      lastUpdated: json['last_updated'] != null
          ? DateTime.fromMillisecondsSinceEpoch(json['last_updated'] as int)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'lat': lat,
      'lon': lon,
      'country': country,
      'state': state,
      'is_favorite': isFavorite,
      'last_updated': lastUpdated?.millisecondsSinceEpoch,
    };
  }

  factory LocationModel.fromEntity(LocationEntity entity) {
    return LocationModel(
      name: entity.name,
      lat: entity.lat,
      lon: entity.lon,
      country: entity.country,
      state: entity.state,
      isFavorite: entity.isFavorite,
      lastUpdated: entity.lastUpdated,
    );
  }
}

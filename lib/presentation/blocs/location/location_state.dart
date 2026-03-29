import 'package:equatable/equatable.dart';
import '../../../domain/entities/location_entity.dart';

abstract class LocationState extends Equatable {
  const LocationState();

  @override
  List<Object?> get props => [];
}

class LocationInitial extends LocationState {
  const LocationInitial();
}

class LocationLoading extends LocationState {
  const LocationLoading();
}

class LocationLoaded extends LocationState {
  final LocationEntity currentLocation;
  final List<LocationEntity> savedLocations;

  const LocationLoaded({
    required this.currentLocation,
    this.savedLocations = const [],
  });

  LocationLoaded copyWith({
    LocationEntity? currentLocation,
    List<LocationEntity>? savedLocations,
  }) {
    return LocationLoaded(
      currentLocation: currentLocation ?? this.currentLocation,
      savedLocations: savedLocations ?? this.savedLocations,
    );
  }

  @override
  List<Object?> get props => [currentLocation, savedLocations];
}

class LocationPermissionDenied extends LocationState {
  final String message;

  const LocationPermissionDenied({required this.message});

  @override
  List<Object?> get props => [message];
}

class LocationError extends LocationState {
  final String message;

  const LocationError({required this.message});

  @override
  List<Object?> get props => [message];
}

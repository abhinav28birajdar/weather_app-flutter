import 'package:equatable/equatable.dart';
import '../../../domain/entities/location_entity.dart';

abstract class LocationEvent extends Equatable {
  const LocationEvent();

  @override
  List<Object?> get props => [];
}

class GetCurrentLocationEvent extends LocationEvent {
  const GetCurrentLocationEvent();
}

class LoadDefaultLocationEvent extends LocationEvent {
  const LoadDefaultLocationEvent();
}

class LoadSavedLocations extends LocationEvent {
  const LoadSavedLocations();
}

class SaveLocationEvent extends LocationEvent {
  final LocationEntity location;

  const SaveLocationEvent({required this.location});

  @override
  List<Object?> get props => [location];
}

class DeleteLocationEvent extends LocationEvent {
  final LocationEntity location;

  const DeleteLocationEvent({required this.location});

  @override
  List<Object?> get props => [location];
}

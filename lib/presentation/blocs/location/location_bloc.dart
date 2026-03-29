import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/usecases/usecase.dart';
import '../../../domain/usecases/get_current_location.dart';
import '../../../domain/usecases/get_saved_locations.dart';
import '../../../domain/usecases/save_location.dart';
import '../../../domain/usecases/delete_location.dart';
import '../../../domain/entities/location_entity.dart';
import 'location_event.dart';
import 'location_state.dart';

class LocationBloc extends Bloc<LocationEvent, LocationState> {
  final GetCurrentLocationUseCase getCurrentLocation;
  final GetSavedLocationsUseCase getSavedLocations;
  final SaveLocationUseCase saveLocation;
  final DeleteLocationUseCase deleteLocation;

  LocationBloc({
    required this.getCurrentLocation,
    required this.getSavedLocations,
    required this.saveLocation,
    required this.deleteLocation,
  }) : super(const LocationInitial()) {
    on<GetCurrentLocationEvent>(_onGetCurrentLocation);
    on<LoadDefaultLocationEvent>(_onLoadDefaultLocation);
    on<LoadSavedLocations>(_onLoadSavedLocations);
    on<SaveLocationEvent>(_onSaveLocation);
    on<DeleteLocationEvent>(_onDeleteLocation);
  }

  Future<void> _onGetCurrentLocation(
      GetCurrentLocationEvent event, Emitter<LocationState> emit) async {
    emit(const LocationLoading());

    final result = await getCurrentLocation(const NoParams());

    result.fold(
      (failure) {
        if (failure.message.contains('permission') ||
            failure.message.contains('denied')) {
          emit(LocationPermissionDenied(message: failure.message));
        } else {
          emit(LocationError(message: failure.message));
        }
      },
      (location) async {
        // Also load saved locations
        final savedResult = await getSavedLocations(const NoParams());
        final savedLocations = savedResult.fold(
          (_) => <dynamic>[],
          (locations) => locations,
        );
        emit(LocationLoaded(
          currentLocation: location,
          savedLocations: List.from(savedLocations),
        ));
      },
    );
  }

  Future<void> _onLoadDefaultLocation(
      LoadDefaultLocationEvent event, Emitter<LocationState> emit) async {
    // Load a default location (London) for testing if location fails
    final savedResult = await getSavedLocations(const NoParams());
    final savedLocations = savedResult.fold(
      (_) => <dynamic>[],
      (locations) => locations,
    );

    // Default to London as fallback
    emit(LocationLoaded(
      currentLocation: const LocationEntity(
        name: 'London',
        lat: 51.5074,
        lon: -0.1278,
        country: 'United Kingdom',
      ),
      savedLocations: List.from(savedLocations),
    ));
  }

  Future<void> _onLoadSavedLocations(
      LoadSavedLocations event, Emitter<LocationState> emit) async {
    final result = await getSavedLocations(const NoParams());

    result.fold(
      (failure) {}, // Silently fail for saved locations
      (locations) {
        if (state is LocationLoaded) {
          emit((state as LocationLoaded).copyWith(savedLocations: locations));
        }
      },
    );
  }

  Future<void> _onSaveLocation(
      SaveLocationEvent event, Emitter<LocationState> emit) async {
    await saveLocation(event.location);

    if (state is LocationLoaded) {
      final savedResult = await getSavedLocations(const NoParams());
      savedResult.fold(
        (_) {},
        (locations) =>
            emit((state as LocationLoaded).copyWith(savedLocations: locations)),
      );
    }
  }

  Future<void> _onDeleteLocation(
      DeleteLocationEvent event, Emitter<LocationState> emit) async {
    await deleteLocation(event.location);

    if (state is LocationLoaded) {
      final savedResult = await getSavedLocations(const NoParams());
      savedResult.fold(
        (_) {},
        (locations) =>
            emit((state as LocationLoaded).copyWith(savedLocations: locations)),
      );
    }
  }
}

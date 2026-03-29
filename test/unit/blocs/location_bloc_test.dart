import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:weather_app/core/error/failures.dart';
import 'package:weather_app/core/usecases/usecase.dart';
import 'package:weather_app/presentation/blocs/location/location_bloc.dart';
import 'package:weather_app/presentation/blocs/location/location_event.dart';
import 'package:weather_app/presentation/blocs/location/location_state.dart';

import '../../mocks/mock_classes.dart';
import '../../mocks/test_fixtures.dart';

void main() {
  late LocationBloc locationBloc;
  late MockGetCurrentLocationUseCase mockGetCurrentLocation;
  late MockGetSavedLocationsUseCase mockGetSavedLocations;
  late MockSaveLocationUseCase mockSaveLocation;
  late MockDeleteLocationUseCase mockDeleteLocation;

  setUpAll(() {
    registerFallbackValue(const NoParams());
    registerFallbackValue(TestFixtures.testLocation);
  });

  setUp(() {
    mockGetCurrentLocation = MockGetCurrentLocationUseCase();
    mockGetSavedLocations = MockGetSavedLocationsUseCase();
    mockSaveLocation = MockSaveLocationUseCase();
    mockDeleteLocation = MockDeleteLocationUseCase();
    locationBloc = LocationBloc(
      getCurrentLocation: mockGetCurrentLocation,
      getSavedLocations: mockGetSavedLocations,
      saveLocation: mockSaveLocation,
      deleteLocation: mockDeleteLocation,
    );
  });

  tearDown(() {
    locationBloc.close();
  });

  group('LocationBloc', () {
    test('initial state is LocationInitial', () {
      expect(locationBloc.state, const LocationInitial());
    });

    blocTest<LocationBloc, LocationState>(
      'emits [LocationLoading, LocationLoaded] when GetCurrentLocationEvent succeeds',
      build: () {
        when(() => mockGetCurrentLocation(any()))
            .thenAnswer((_) async => Right(TestFixtures.testLocation));
        when(() => mockGetSavedLocations(any()))
            .thenAnswer((_) async => Right(TestFixtures.testLocations));
        return locationBloc;
      },
      act: (bloc) => bloc.add(const GetCurrentLocationEvent()),
      expect: () => [
        const LocationLoading(),
        isA<LocationLoaded>()
            .having((s) => s.currentLocation.name, 'name', 'London'),
      ],
    );

    blocTest<LocationBloc, LocationState>(
      'emits [LocationLoading, LocationError] when GetCurrentLocation fails',
      build: () {
        when(() => mockGetCurrentLocation(any())).thenAnswer((_) async =>
            const Left(LocationFailure(message: 'Location not available')));
        return locationBloc;
      },
      act: (bloc) => bloc.add(const GetCurrentLocationEvent()),
      expect: () => [
        const LocationLoading(),
        isA<LocationError>(),
      ],
    );
  });
}

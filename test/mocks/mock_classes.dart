import 'package:mocktail/mocktail.dart';

import 'package:weather_app/core/services/connectivity_service.dart';
import 'package:weather_app/core/services/location_service.dart';
import 'package:weather_app/data/datasources/weather_remote_datasource.dart';
import 'package:weather_app/data/datasources/weather_local_datasource.dart';
import 'package:weather_app/domain/repositories/weather_repository.dart';
import 'package:weather_app/domain/usecases/get_current_weather.dart';
import 'package:weather_app/domain/usecases/get_forecast.dart';
import 'package:weather_app/domain/usecases/search_location.dart';
import 'package:weather_app/domain/usecases/get_current_location.dart';
import 'package:weather_app/domain/usecases/get_saved_locations.dart';
import 'package:weather_app/domain/usecases/save_location.dart';
import 'package:weather_app/domain/usecases/delete_location.dart';
import 'package:weather_app/domain/usecases/get_air_quality.dart';

// ─── Repository Mocks ───
class MockWeatherRepository extends Mock implements WeatherRepository {}

// ─── Data Source Mocks ───
class MockWeatherRemoteDataSource extends Mock
    implements WeatherRemoteDataSource {}

class MockWeatherLocalDataSource extends Mock
    implements WeatherLocalDataSource {}

// ─── Service Mocks ───
class MockConnectivityService extends Mock implements ConnectivityService {}

class MockLocationService extends Mock implements LocationService {}

// ─── Use Case Mocks ───
class MockGetCurrentWeatherUseCase extends Mock
    implements GetCurrentWeatherUseCase {}

class MockGetForecastUseCase extends Mock implements GetForecastUseCase {}

class MockSearchLocationUseCase extends Mock implements SearchLocationUseCase {}

class MockGetCurrentLocationUseCase extends Mock
    implements GetCurrentLocationUseCase {}

class MockGetSavedLocationsUseCase extends Mock
    implements GetSavedLocationsUseCase {}

class MockSaveLocationUseCase extends Mock implements SaveLocationUseCase {}

class MockDeleteLocationUseCase extends Mock implements DeleteLocationUseCase {}

class MockGetAirQualityUseCase extends Mock implements GetAirQualityUseCase {}

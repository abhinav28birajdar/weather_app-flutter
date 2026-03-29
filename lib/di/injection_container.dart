import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/constants/app_constants.dart';
import '../core/services/connectivity_service.dart';
import '../core/services/location_service.dart';
import '../data/datasources/weather_remote_datasource.dart';
import '../data/datasources/weather_local_datasource.dart';
import '../data/repositories/weather_repository_impl.dart';
import '../domain/repositories/weather_repository.dart';
import '../domain/usecases/get_current_weather.dart';
import '../domain/usecases/get_forecast.dart';
import '../domain/usecases/search_location.dart';
import '../domain/usecases/get_current_location.dart';
import '../domain/usecases/get_saved_locations.dart';
import '../domain/usecases/save_location.dart';
import '../domain/usecases/delete_location.dart';
import '../domain/usecases/get_air_quality.dart';
import '../presentation/blocs/weather/weather_bloc.dart';
import '../presentation/blocs/forecast/forecast_bloc.dart';
import '../presentation/blocs/location/location_bloc.dart';
import '../presentation/blocs/search/search_bloc.dart';
import '../presentation/blocs/settings/settings_bloc.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // ─── External Dependencies ───
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  sl.registerLazySingleton<Dio>(() {
    final dio = Dio(BaseOptions(
      connectTimeout: AppConstants.apiTimeout,
      receiveTimeout: AppConstants.apiTimeout,
      sendTimeout: AppConstants.apiTimeout,
    ));
    return dio;
  });

  // ─── Core Services ───
  sl.registerLazySingleton<ConnectivityService>(() => ConnectivityService());

  sl.registerLazySingleton<LocationService>(() => LocationService());

  // ─── Data Sources ───
  sl.registerLazySingleton<WeatherRemoteDataSource>(
    () => WeatherRemoteDataSourceImpl(dio: sl<Dio>()),
  );

  sl.registerLazySingleton<WeatherLocalDataSource>(
    () => WeatherLocalDataSourceImpl(
      prefs: sl<SharedPreferences>(),
    ),
  );

  // ─── Repositories ───
  sl.registerLazySingleton<WeatherRepository>(
    () => WeatherRepositoryImpl(
      remoteDataSource: sl<WeatherRemoteDataSource>(),
      localDataSource: sl<WeatherLocalDataSource>(),
      connectivityService: sl<ConnectivityService>(),
    ),
  );

  // ─── Use Cases ───
  sl.registerLazySingleton(
      () => GetCurrentWeatherUseCase(sl<WeatherRepository>()));
  sl.registerLazySingleton(() => GetForecastUseCase(sl<WeatherRepository>()));
  sl.registerLazySingleton(
      () => SearchLocationUseCase(sl<WeatherRepository>()));
  sl.registerLazySingleton(
      () => GetCurrentLocationUseCase(sl<LocationService>()));
  sl.registerLazySingleton(
      () => GetSavedLocationsUseCase(sl<WeatherRepository>()));
  sl.registerLazySingleton(() => SaveLocationUseCase(sl<WeatherRepository>()));
  sl.registerLazySingleton(
      () => DeleteLocationUseCase(sl<WeatherRepository>()));
  sl.registerLazySingleton(() => GetAirQualityUseCase(sl<WeatherRepository>()));

  // ─── BLoCs ───
  sl.registerFactory(
    () => WeatherBloc(
      getCurrentWeather: sl<GetCurrentWeatherUseCase>(),
    ),
  );

  sl.registerFactory(
    () => ForecastBloc(
      getForecast: sl<GetForecastUseCase>(),
    ),
  );

  sl.registerFactory(
    () => LocationBloc(
      getCurrentLocation: sl<GetCurrentLocationUseCase>(),
      getSavedLocations: sl<GetSavedLocationsUseCase>(),
      saveLocation: sl<SaveLocationUseCase>(),
      deleteLocation: sl<DeleteLocationUseCase>(),
    ),
  );

  sl.registerFactory(
    () => SearchBloc(
      searchLocation: sl<SearchLocationUseCase>(),
      localDataSource: sl<WeatherLocalDataSource>(),
    ),
  );

  sl.registerFactory(
    () => SettingsBloc(
      prefs: sl<SharedPreferences>(),
      localDataSource: sl<WeatherLocalDataSource>(),
    ),
  );
}

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../data/datasources/weather_local_datasource.dart';
import 'settings_event.dart';
import 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  final SharedPreferences prefs;
  final WeatherLocalDataSource localDataSource;

  static const String _themeModeKey = 'theme_mode';
  static const String _tempUnitKey = 'temperature_unit';
  static const String _windUnitKey = 'wind_speed_unit';
  static const String _pressureUnitKey = 'pressure_unit';
  static const String _timeFormatKey = 'time_format';
  static const String _weatherAlertsKey = 'weather_alerts';
  static const String _dailyNotifKey = 'daily_notification';
  static const String _severeWarningsKey = 'severe_warnings';

  SettingsBloc({
    required this.prefs,
    required this.localDataSource,
  }) : super(const SettingsState()) {
    on<LoadSettings>(_onLoadSettings);
    on<ChangeThemeMode>(_onChangeThemeMode);
    on<ChangeTemperatureUnit>(_onChangeTemperatureUnit);
    on<ChangeWindSpeedUnit>(_onChangeWindSpeedUnit);
    on<ChangePressureUnit>(_onChangePressureUnit);
    on<ChangeTimeFormat>(_onChangeTimeFormat);
    on<ToggleWeatherAlerts>(_onToggleWeatherAlerts);
    on<ToggleDailyNotification>(_onToggleDailyNotification);
    on<ToggleSevereWarnings>(_onToggleSevereWarnings);
    on<ClearAppCache>(_onClearCache);
  }

  void _onLoadSettings(LoadSettings event, Emitter<SettingsState> emit) {
    emit(SettingsState(
      themeMode: ThemeModeSetting.values[prefs.getInt(_themeModeKey) ?? 2],
      temperatureUnit: TemperatureUnit.values[prefs.getInt(_tempUnitKey) ?? 0],
      windSpeedUnit: WindSpeedUnit.values[prefs.getInt(_windUnitKey) ?? 0],
      pressureUnit: PressureUnit.values[prefs.getInt(_pressureUnitKey) ?? 0],
      timeFormat: TimeFormatSetting.values[prefs.getInt(_timeFormatKey) ?? 1],
      weatherAlerts: prefs.getBool(_weatherAlertsKey) ?? true,
      dailyForecastNotification: prefs.getBool(_dailyNotifKey) ?? false,
      severeWeatherWarnings: prefs.getBool(_severeWarningsKey) ?? true,
    ));
  }

  Future<void> _onChangeThemeMode(
      ChangeThemeMode event, Emitter<SettingsState> emit) async {
    await prefs.setInt(_themeModeKey, event.themeMode.index);
    emit(state.copyWith(themeMode: event.themeMode));
  }

  Future<void> _onChangeTemperatureUnit(
      ChangeTemperatureUnit event, Emitter<SettingsState> emit) async {
    await prefs.setInt(_tempUnitKey, event.unit.index);
    emit(state.copyWith(temperatureUnit: event.unit));
  }

  Future<void> _onChangeWindSpeedUnit(
      ChangeWindSpeedUnit event, Emitter<SettingsState> emit) async {
    await prefs.setInt(_windUnitKey, event.unit.index);
    emit(state.copyWith(windSpeedUnit: event.unit));
  }

  Future<void> _onChangePressureUnit(
      ChangePressureUnit event, Emitter<SettingsState> emit) async {
    await prefs.setInt(_pressureUnitKey, event.unit.index);
    emit(state.copyWith(pressureUnit: event.unit));
  }

  Future<void> _onChangeTimeFormat(
      ChangeTimeFormat event, Emitter<SettingsState> emit) async {
    await prefs.setInt(_timeFormatKey, event.format.index);
    emit(state.copyWith(timeFormat: event.format));
  }

  Future<void> _onToggleWeatherAlerts(
      ToggleWeatherAlerts event, Emitter<SettingsState> emit) async {
    final value = !state.weatherAlerts;
    await prefs.setBool(_weatherAlertsKey, value);
    emit(state.copyWith(weatherAlerts: value));
  }

  Future<void> _onToggleDailyNotification(
      ToggleDailyNotification event, Emitter<SettingsState> emit) async {
    final value = !state.dailyForecastNotification;
    await prefs.setBool(_dailyNotifKey, value);
    emit(state.copyWith(dailyForecastNotification: value));
  }

  Future<void> _onToggleSevereWarnings(
      ToggleSevereWarnings event, Emitter<SettingsState> emit) async {
    final value = !state.severeWeatherWarnings;
    await prefs.setBool(_severeWarningsKey, value);
    emit(state.copyWith(severeWeatherWarnings: value));
  }

  Future<void> _onClearCache(
      ClearAppCache event, Emitter<SettingsState> emit) async {
    await localDataSource.clearCache();
  }
}

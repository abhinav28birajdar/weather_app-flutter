import 'package:equatable/equatable.dart';
import 'settings_state.dart';

abstract class SettingsEvent extends Equatable {
  const SettingsEvent();

  @override
  List<Object?> get props => [];
}

class LoadSettings extends SettingsEvent {
  const LoadSettings();
}

class ChangeThemeMode extends SettingsEvent {
  final ThemeModeSetting themeMode;

  const ChangeThemeMode({required this.themeMode});

  @override
  List<Object?> get props => [themeMode];
}

class ChangeTemperatureUnit extends SettingsEvent {
  final TemperatureUnit unit;

  const ChangeTemperatureUnit({required this.unit});

  @override
  List<Object?> get props => [unit];
}

class ChangeWindSpeedUnit extends SettingsEvent {
  final WindSpeedUnit unit;

  const ChangeWindSpeedUnit({required this.unit});

  @override
  List<Object?> get props => [unit];
}

class ChangePressureUnit extends SettingsEvent {
  final PressureUnit unit;

  const ChangePressureUnit({required this.unit});

  @override
  List<Object?> get props => [unit];
}

class ChangeTimeFormat extends SettingsEvent {
  final TimeFormatSetting format;

  const ChangeTimeFormat({required this.format});

  @override
  List<Object?> get props => [format];
}

class ToggleWeatherAlerts extends SettingsEvent {
  const ToggleWeatherAlerts();
}

class ToggleDailyNotification extends SettingsEvent {
  const ToggleDailyNotification();
}

class ToggleSevereWarnings extends SettingsEvent {
  const ToggleSevereWarnings();
}

class ClearAppCache extends SettingsEvent {
  const ClearAppCache();
}

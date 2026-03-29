import 'package:equatable/equatable.dart';

class SettingsState extends Equatable {
  final ThemeModeSetting themeMode;
  final TemperatureUnit temperatureUnit;
  final WindSpeedUnit windSpeedUnit;
  final PressureUnit pressureUnit;
  final TimeFormatSetting timeFormat;
  final bool weatherAlerts;
  final bool dailyForecastNotification;
  final bool severeWeatherWarnings;

  const SettingsState({
    this.themeMode = ThemeModeSetting.system,
    this.temperatureUnit = TemperatureUnit.celsius,
    this.windSpeedUnit = WindSpeedUnit.kmh,
    this.pressureUnit = PressureUnit.hPa,
    this.timeFormat = TimeFormatSetting.h24,
    this.weatherAlerts = true,
    this.dailyForecastNotification = false,
    this.severeWeatherWarnings = true,
  });

  SettingsState copyWith({
    ThemeModeSetting? themeMode,
    TemperatureUnit? temperatureUnit,
    WindSpeedUnit? windSpeedUnit,
    PressureUnit? pressureUnit,
    TimeFormatSetting? timeFormat,
    bool? weatherAlerts,
    bool? dailyForecastNotification,
    bool? severeWeatherWarnings,
  }) {
    return SettingsState(
      themeMode: themeMode ?? this.themeMode,
      temperatureUnit: temperatureUnit ?? this.temperatureUnit,
      windSpeedUnit: windSpeedUnit ?? this.windSpeedUnit,
      pressureUnit: pressureUnit ?? this.pressureUnit,
      timeFormat: timeFormat ?? this.timeFormat,
      weatherAlerts: weatherAlerts ?? this.weatherAlerts,
      dailyForecastNotification:
          dailyForecastNotification ?? this.dailyForecastNotification,
      severeWeatherWarnings:
          severeWeatherWarnings ?? this.severeWeatherWarnings,
    );
  }

  bool get useMetric => temperatureUnit == TemperatureUnit.celsius;
  bool get use24Hour => timeFormat == TimeFormatSetting.h24;

  String get windSpeedUnitString {
    switch (windSpeedUnit) {
      case WindSpeedUnit.kmh:
        return 'km/h';
      case WindSpeedUnit.ms:
        return 'm/s';
      case WindSpeedUnit.mph:
        return 'mph';
    }
  }

  String get pressureUnitString {
    switch (pressureUnit) {
      case PressureUnit.hPa:
        return 'hPa';
      case PressureUnit.inHg:
        return 'inHg';
      case PressureUnit.mmHg:
        return 'mmHg';
    }
  }

  @override
  List<Object?> get props => [
        themeMode,
        temperatureUnit,
        windSpeedUnit,
        pressureUnit,
        timeFormat,
        weatherAlerts,
        dailyForecastNotification,
        severeWeatherWarnings,
      ];
}

enum ThemeModeSetting { light, dark, system }

enum TemperatureUnit { celsius, fahrenheit }

enum WindSpeedUnit { kmh, ms, mph }

enum PressureUnit { hPa, inHg, mmHg }

enum TimeFormatSetting { h12, h24 }

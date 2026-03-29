class AppConstants {
  AppConstants._();

  // ─── App Info ───
  static const String appName = 'Weather App';
  static const String appVersion = '1.0.0';

  // ─── API Configuration ───
  static const String openWeatherBaseUrl =
      'https://api.openweathermap.org/data/2.5';
  static const String openWeatherGeoUrl =
      'https://api.openweathermap.org/geo/1.0';
  static const String openWeatherIconUrl = 'https://openweathermap.org/img/wn';
  static const Duration apiTimeout = Duration(seconds: 30);
  static const int maxRetries = 3;

  // ─── Cache Configuration ───
  static const Duration weatherCacheExpiry = Duration(minutes: 30);
  static const Duration forecastCacheExpiry = Duration(hours: 2);
  static const Duration searchCacheExpiry = Duration(days: 7);
  static const int maxCachedLocations = 10;
  static const int maxSearchHistory = 20;

  // ─── Auto Refresh ───
  static const Duration autoRefreshInterval = Duration(minutes: 30);
  static const Duration searchDebounce = Duration(milliseconds: 500);

  // ─── Spacing & Sizing ───
  static const double paddingXS = 4.0;
  static const double paddingSM = 8.0;
  static const double paddingMD = 16.0;
  static const double paddingLG = 24.0;
  static const double paddingXL = 32.0;
  static const double paddingXXL = 48.0;

  static const double borderRadiusSM = 8.0;
  static const double borderRadiusMD = 12.0;
  static const double borderRadiusLG = 16.0;
  static const double borderRadiusXL = 20.0;
  static const double borderRadiusXXL = 28.0;

  static const double iconSizeSM = 16.0;
  static const double iconSizeMD = 24.0;
  static const double iconSizeLG = 32.0;
  static const double iconSizeXL = 48.0;
  static const double iconSizeXXL = 64.0;

  // ─── Chart Configuration ───
  static const int chartDataPoints = 24;
  static const double chartHeight = 200.0;

  // ─── Map Configuration ───
  static const double defaultMapZoom = 10.0;

  // ─── Default Settings ───
  static const String defaultUnit = 'metric';
  static const String defaultWindUnit = 'km/h';
  static const String defaultPressureUnit = 'hPa';
  static const String defaultTimeFormat = '24h';
  static const bool defaultDarkMode = false;

  // ─── Severe Weather ───
  static const List<String> severeWeatherTypes = [
    'Tornado',
    'Severe Thunderstorm',
    'Flash Flood',
    'Blizzard',
    'Ice Storm',
    'Hurricane',
    'Heat Wave',
    'Cold Wave',
  ];
}

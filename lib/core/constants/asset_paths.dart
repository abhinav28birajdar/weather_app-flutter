class AssetPaths {
  AssetPaths._();

  // ─── Lottie Animations ───
  static const String _lottiePath = 'assets/lottie';

  static const String clearDay = '$_lottiePath/clear_day.json';
  static const String clearNight = '$_lottiePath/clear_night.json';
  static const String cloudy = '$_lottiePath/cloudy.json';
  static const String partlyCloudyDay = '$_lottiePath/partly_cloudy_day.json';
  static const String partlyCloudyNight =
      '$_lottiePath/partly_cloudy_night.json';
  static const String rain = '$_lottiePath/rain.json';
  static const String heavyRain = '$_lottiePath/heavy_rain.json';
  static const String thunderstorm = '$_lottiePath/thunderstorm.json';
  static const String snow = '$_lottiePath/snow.json';
  static const String mist = '$_lottiePath/mist.json';
  static const String sunnyDay = '$_lottiePath/sunny_day.json';
  static const String loading = '$_lottiePath/loading.json';
  static const String weatherLoading = '$_lottiePath/weather_loading.json';
  static const String error = '$_lottiePath/error.json';
  static const String noData = '$_lottiePath/no_data.json';
  static const String locationPin = '$_lottiePath/location_pin.json';
  static const String success = '$_lottiePath/success.json';

  /// Returns the Lottie asset path for a given weather condition
  static String getLottieForCondition(String condition,
      {bool isNight = false}) {
    final lower = condition.toLowerCase();

    if (lower.contains('thunder') || lower.contains('storm')) {
      return thunderstorm;
    }
    if (lower.contains('heavy rain') || lower.contains('extreme')) {
      return heavyRain;
    }
    if (lower.contains('rain') || lower.contains('drizzle')) {
      return rain;
    }
    if (lower.contains('snow') || lower.contains('sleet')) {
      return snow;
    }
    if (lower.contains('mist') ||
        lower.contains('fog') ||
        lower.contains('haze') ||
        lower.contains('smoke')) {
      return mist;
    }
    if (lower.contains('partly') || lower.contains('few clouds')) {
      return isNight ? partlyCloudyNight : partlyCloudyDay;
    }
    if (lower.contains('cloud') || lower.contains('overcast')) {
      return cloudy;
    }
    if (lower.contains('clear') || lower.contains('sunny')) {
      return isNight ? clearNight : clearDay;
    }
    return isNight ? clearNight : clearDay;
  }
}

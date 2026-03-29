import 'package:weather_app/domain/entities/weather_entity.dart';
import 'package:weather_app/domain/entities/forecast_entity.dart';
import 'package:weather_app/domain/entities/location_entity.dart';
import 'package:weather_app/domain/entities/air_quality_entity.dart';

class TestFixtures {
  static WeatherEntity get testWeather => WeatherEntity(
        temperature: 25.0,
        tempMin: 20.0,
        tempMax: 30.0,
        feelsLike: 27.0,
        humidity: 60,
        pressure: 1013,
        windSpeed: 5.5,
        windDirection: 180,
        visibility: 10000,
        cloudiness: 40,
        uvIndex: 5.0,
        condition: 'Clear',
        description: 'clear sky',
        icon: '01d',
        cityName: 'London',
        country: 'GB',
        lat: 51.5074,
        lon: -0.1278,
        lastUpdated: DateTime(2024, 1, 15, 12, 0),
        sunrise: DateTime(2024, 1, 15, 7, 30),
        sunset: DateTime(2024, 1, 15, 16, 30),
      );

  static LocationEntity get testLocation => const LocationEntity(
        name: 'London',
        lat: 51.5074,
        lon: -0.1278,
        country: 'GB',
        state: 'England',
      );

  static LocationEntity get testLocation2 => const LocationEntity(
        name: 'Paris',
        lat: 48.8566,
        lon: 2.3522,
        country: 'FR',
        state: 'Île-de-France',
      );

  static List<LocationEntity> get testLocations =>
      [testLocation, testLocation2];

  static ForecastEntity get testForecast => ForecastEntity(
        dateTime: DateTime(2024, 1, 15, 12, 0),
        temperature: 22.0,
        tempMin: 18.0,
        tempMax: 26.0,
        feelsLike: 23.0,
        humidity: 55,
        pressure: 1015,
        windSpeed: 4.0,
        windDirection: 200,
        cloudiness: 30,
        condition: 'Clouds',
        description: 'scattered clouds',
        icon: '03d',
        precipitationProbability: 0.2,
      );

  static List<ForecastEntity> get testHourlyForecasts => List.generate(
        24,
        (i) => ForecastEntity(
          dateTime: DateTime(2024, 1, 15, i),
          temperature: 18.0 + i * 0.5,
          tempMin: 17.0 + i * 0.3,
          tempMax: 20.0 + i * 0.7,
          feelsLike: 19.0 + i * 0.4,
          humidity: 60 - i,
          pressure: 1013,
          windSpeed: 3.0 + i * 0.1,
          windDirection: 180,
          cloudiness: 40,
          condition: 'Clear',
          description: 'clear sky',
          icon: i < 6 || i > 18 ? '01n' : '01d',
          precipitationProbability: 0.1,
        ),
      );

  static AirQualityEntity get testAirQuality => AirQualityEntity(
        aqi: 2,
        co: 230.0,
        no: 0.5,
        no2: 10.0,
        o3: 60.0,
        so2: 5.0,
        pm2_5: 12.0,
        pm10: 20.0,
        nh3: 1.0,
        dateTime: DateTime(2024, 1, 15, 12, 0),
      );
}

import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../../core/usecases/usecase.dart';
import '../entities/weather_entity.dart';
import '../repositories/weather_repository.dart';

class GetCurrentWeatherUseCase
    implements UseCase<WeatherEntity, WeatherParams> {
  final WeatherRepository repository;

  GetCurrentWeatherUseCase(this.repository);

  @override
  Future<Either<Failure, WeatherEntity>> call(WeatherParams params) {
    return repository.getCurrentWeather(params.lat, params.lon);
  }
}

class WeatherParams {
  final double lat;
  final double lon;

  const WeatherParams({required this.lat, required this.lon});
}

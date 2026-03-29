import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../../core/usecases/usecase.dart';
import '../entities/forecast_entity.dart';
import '../repositories/weather_repository.dart';

class GetForecastUseCase
    implements UseCase<ForecastResponseEntity, ForecastParams> {
  final WeatherRepository repository;

  GetForecastUseCase(this.repository);

  @override
  Future<Either<Failure, ForecastResponseEntity>> call(ForecastParams params) {
    return repository.getForecast(params.lat, params.lon);
  }
}

class ForecastParams {
  final double lat;
  final double lon;

  const ForecastParams({required this.lat, required this.lon});
}

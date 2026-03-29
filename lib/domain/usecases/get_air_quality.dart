import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../../core/usecases/usecase.dart';
import '../entities/air_quality_entity.dart';
import '../repositories/weather_repository.dart';

class GetAirQualityUseCase
    implements UseCase<AirQualityEntity, AirQualityParams> {
  final WeatherRepository repository;

  GetAirQualityUseCase(this.repository);

  @override
  Future<Either<Failure, AirQualityEntity>> call(AirQualityParams params) {
    return repository.getAirQuality(params.lat, params.lon);
  }
}

class AirQualityParams {
  final double lat;
  final double lon;

  const AirQualityParams({required this.lat, required this.lon});
}

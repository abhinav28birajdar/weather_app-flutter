import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../../core/usecases/usecase.dart';
import '../entities/location_entity.dart';
import '../repositories/weather_repository.dart';

class GetSavedLocationsUseCase
    implements UseCase<List<LocationEntity>, NoParams> {
  final WeatherRepository repository;

  GetSavedLocationsUseCase(this.repository);

  @override
  Future<Either<Failure, List<LocationEntity>>> call(NoParams params) {
    return repository.getSavedLocations();
  }
}

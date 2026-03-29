import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../../core/usecases/usecase.dart';
import '../entities/location_entity.dart';
import '../repositories/weather_repository.dart';

class SaveLocationUseCase implements UseCase<void, LocationEntity> {
  final WeatherRepository repository;

  SaveLocationUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(LocationEntity location) {
    return repository.saveLocation(location);
  }
}

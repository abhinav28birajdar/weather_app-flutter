import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../../core/usecases/usecase.dart';
import '../entities/location_entity.dart';
import '../repositories/weather_repository.dart';

class SearchLocationUseCase implements UseCase<List<LocationEntity>, String> {
  final WeatherRepository repository;

  SearchLocationUseCase(this.repository);

  @override
  Future<Either<Failure, List<LocationEntity>>> call(String query) {
    return repository.searchLocations(query);
  }
}

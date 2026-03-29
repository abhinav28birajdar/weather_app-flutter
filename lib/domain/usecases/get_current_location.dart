import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../../core/error/exceptions.dart';
import '../../core/usecases/usecase.dart';
import '../../core/services/location_service.dart';
import '../entities/location_entity.dart';

class GetCurrentLocationUseCase implements UseCase<LocationEntity, NoParams> {
  final LocationService locationService;

  GetCurrentLocationUseCase(this.locationService);

  @override
  Future<Either<Failure, LocationEntity>> call(NoParams params) async {
    try {
      final position = await locationService.getCurrentPosition();
      final cityName = await locationService.getCityFromCoordinates(
        position.latitude,
        position.longitude,
      );

      return Right(LocationEntity(
        name: cityName,
        lat: position.latitude,
        lon: position.longitude,
      ));
    } on LocationException catch (e) {
      return Left(LocationFailure(message: e.message));
    } catch (e) {
      return Left(LocationFailure(message: 'Failed to get location: $e'));
    }
  }
}

import 'package:dartz/dartz.dart';
import '../error/failures.dart';

/// Base use case interface. All use cases should implement this.
abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

/// Use case that requires no parameters.
class NoParams {
  const NoParams();
}

import 'package:dartz_plus/dartz_plus.dart';
import 'package:mobile/domain/entities/app_error.dart';

abstract class UseCase<Type, Params> {
  Future<Either<AppError, Type>> call(Params params);
}

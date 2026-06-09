import 'package:dartz_plus/dartz_plus.dart';
import 'package:mobile/domain/entities/app_error.dart';

// ignore: avoid_types_as_parameter_names
abstract class UseCase<Type, Params> {
  Future<Either<AppError, Type>> call(Params params);
}

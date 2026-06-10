import 'package:dartz_plus/dartz_plus.dart';

import '../entities/app_error.dart';
import '../entities/no_params.dart';
import '../repositories/app_repository.dart';
import 'usecase.dart';

class GetPreferredTheme extends UseCase<String, NoParams> {
  final AppRepository appRepository;

  GetPreferredTheme(this.appRepository);

  @override
  Future<Either<AppError, String>> call(NoParams params) async {
    return await appRepository.getPreferredTheme();
  }
}

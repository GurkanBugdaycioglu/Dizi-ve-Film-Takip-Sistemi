import 'package:dartz_plus/dartz_plus.dart';
import 'package:mobile/domain/entities/app_error.dart';
import 'package:mobile/domain/entities/movie_entity.dart';
import 'package:mobile/domain/entities/no_params.dart';
import 'package:mobile/domain/repositories/movie_repository.dart';
import 'package:mobile/domain/usecases/usecase.dart';

class GetPlayingNow extends UseCase<List<MovieEntity>, NoParams> {
  final MovieRepository repository;

  GetPlayingNow(this.repository);
  
  @override
  Future<Either<AppError, List<MovieEntity>>> call(NoParams noParams) async{
    return await repository.getPlayingNow();
  }
}
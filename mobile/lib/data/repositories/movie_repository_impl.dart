import 'package:dartz_plus/dartz_plus.dart';
import 'package:mobile/data/data_sources/movie_remote_data_source.dart';
import 'package:mobile/data/models/movie_model.dart';
import 'package:mobile/domain/entities/app_error.dart';
import 'package:mobile/domain/entities/movie_entity.dart';
import 'package:mobile/domain/repositories/movie_repository.dart';

class MovieRepositoryImpl extends MovieRepository {
  final MovieRemoteDataSource remoteDataSource;

  MovieRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<AppError, List<MovieModel>>> getTrending() async {
    try{
      final movies = await remoteDataSource.getTrending();
      return Right(movies);
    } on Exception{
      return Left(AppError('Something went wrong'));
    }
  }

  @override
  Future<Either<AppError, List<MovieEntity>>> getComingSoon() async {
    try{
      final movies = await remoteDataSource.getComingSoon();
      return Right(movies);
    } on Exception{
      return Left(AppError('Something went wrong'));
    }
  }

  @override
  Future<Either<AppError, List<MovieEntity>>> getPlayingNow() async {
    try{
      final movies = await remoteDataSource.getPlayingNow();
      return Right(movies);
    } on Exception{
      return Left(AppError('Something went wrong'));
    }
  }

  @override
  Future<Either<AppError, List<MovieEntity>>> getPopular() async {
    try{
      final movies = await remoteDataSource.getPopular();
      return Right(movies);
    } on Exception{
      return Left(AppError('Something went wrong'));
    }
  }
}
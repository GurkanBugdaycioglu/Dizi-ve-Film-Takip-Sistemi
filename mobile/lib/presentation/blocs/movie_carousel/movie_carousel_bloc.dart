import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mobile/domain/entities/movie_entity.dart';
import 'package:mobile/domain/entities/no_params.dart';
import 'package:mobile/domain/usecases/get_trending.dart';
import 'package:mobile/presentation/blocs/movie_backdrop/movie_backdrop_bloc.dart';

part 'movie_carousel_event.dart';
part 'movie_carousel_state.dart';

class MovieCarouselBloc extends Bloc<MovieCarouselEvent, MovieCarouselState> {
  final GetTrending getTrending;
  final MovieBackdropBloc movieBackdropBloc;

  MovieCarouselBloc({
    required this.getTrending,
    required this.movieBackdropBloc,
  }) : super(MovieCarouselInitial()) {
    on<CarouselLoadEvent>((event, emit) async {
      final moviesEither = await getTrending(NoParams());

      moviesEither.fold((failure) => emit(MovieCarouselError()), (movies) {
        movieBackdropBloc.add(
          MovieBackdropChangedEvent(movies[event.defaultIndex]),
        );
        emit(
          MovieCarouselLoaded(movies: movies, defaultIndex: event.defaultIndex),
        );
      });
    });
  }
}

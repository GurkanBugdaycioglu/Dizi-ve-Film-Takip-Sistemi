import 'package:flutter/widgets.dart';
import 'package:mobile/common/screenutil/screenutil.dart';
import 'package:mobile/domain/entities/movie_entity.dart';
import 'package:mobile/presentation/journeys/home/movie_carousel/movie_backdrop_widget.dart';
import 'package:mobile/presentation/journeys/home/movie_carousel/movie_data_widget.dart';
import 'package:mobile/presentation/journeys/home/movie_carousel/movie_page_view.dart';
import 'package:mobile/presentation/widgets/movie_app_bar.dart';

class MovieCarouselWidget extends StatelessWidget {
  final List<MovieEntity> movies;
  final int defaultIndex;

  const MovieCarouselWidget({
    super.key,
    required this.movies,
    required this.defaultIndex,
  }) : assert(defaultIndex >= 0, 'defaultIndex cannot be less than 0');

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        MovieBackdropWidget(),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MovieAppBar(),
            SizedBox(height: ScreenUtil().screenHeight * 0.03),
            MoviePageView(movies: movies, initialPage: defaultIndex),
            MovieDataWidget(),
          ],
        ),
      ],
    );
  }
}

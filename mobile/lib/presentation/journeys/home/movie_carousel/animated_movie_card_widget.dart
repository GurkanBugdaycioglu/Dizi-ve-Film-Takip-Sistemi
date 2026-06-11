import 'package:flutter/widgets.dart';
import 'package:mobile/common/constants/size_constants.dart';
import 'package:mobile/common/screenutil/screenutil.dart';
import 'package:mobile/presentation/journeys/home/movie_carousel/movie_card_widget.dart';

class AnimatedMovieCardWidget extends StatelessWidget {
  final int index;
  final int movieId;
  final String posterPath;
  final PageController pageController;

  const AnimatedMovieCardWidget({
    super.key,
    required this.index,
    required this.movieId,
    required this.posterPath,
    required this.pageController,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: pageController,
      builder: (context, child) {
        debugPrint(
          'AnimatedBuilder rebuilding, hasAttached: ${pageController.hasClients}',
        );
        double value = 1;
        if (pageController.position.haveDimensions) {
          value = (pageController.page! - index);
          value = (1 - (value.abs() * 0.1)).clamp(0.0, 1.0);
          return Align(
            alignment: Alignment.topCenter,
            child: SizedBox(
              height:
                  Curves.easeIn.transform(value) *
                  ScreenUtil().screenHeight *
                  0.35,
              width: Sizes.p160,
              child: child,
            ),
          );
        } else {
          return Align(
            alignment: Alignment.topCenter,
            child: SizedBox(
              height:
                  Curves.easeIn.transform(index == 0 ? value : value * 0.5) *
                  ScreenUtil().screenHeight *
                  0.35,
              width: Sizes.p160,
              child: child,
            ),
          );
        }
      },
      child: MovieCardWidget(movieId: movieId, posterPath: posterPath),
    );
  }
}

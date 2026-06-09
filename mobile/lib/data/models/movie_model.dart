import 'package:mobile/domain/entities/movie_entity.dart';

class MovieModel extends MovieEntity {
  final bool adult;
  final String originalTitle;
  final String mediaType;
  final String originalLanguage;
  final List<int> genreIds;
  final double popularity;
  final bool softcore;
  final bool video;
  final int voteCount;

  const MovieModel({
    required this.adult,
    required super.backdropPath,
    required super.id,
    required super.title,
    required this.originalTitle,
    required super.overview,
    required super.posterPath,
    required this.mediaType,
    required this.originalLanguage,
    required this.genreIds,
    required this.popularity,
    required super.releaseDate,
    required this.softcore,
    required this.video,
    required super.voteAverage,
    required this.voteCount,
  });

  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      adult: json['adult'] ?? false,
      backdropPath: json['backdrop_path'] ?? '',
      id: json['id'] ?? 0,
      title: json['title'] ?? 'untitled',
      originalTitle: json['original_title'] ?? '',
      overview: json['overview'] ?? '',
      posterPath: json['poster_path'] ?? '',
      mediaType: json['media_type'] ?? 'unknown',
      originalLanguage: json['original_language'] ?? '',
      genreIds: json['genre_ids'] != null
          ? json['genre_ids'].cast<int>()
          : <int>[],
      popularity: json['popularity']?.toDouble() ?? 0.0,
      releaseDate: json['release_date'] ?? '',
      softcore: json['softcore'] ?? false,
      video: json['video'] ?? false,
      voteAverage: json['vote_average']?.toDouble() ?? 0.0,
      voteCount: json['vote_count'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['adult'] = adult;
    data['backdrop_path'] = backdropPath;
    data['id'] = id;
    data['title'] = title;
    data['original_title'] = originalTitle;
    data['overview'] = overview;
    data['poster_path'] = posterPath;
    data['media_type'] = mediaType;
    data['original_language'] = originalLanguage;
    data['genre_ids'] = genreIds;
    data['popularity'] = popularity;
    data['release_date'] = releaseDate;
    data['softcore'] = softcore;
    data['video'] = video;
    data['vote_average'] = voteAverage;
    data['vote_count'] = voteCount;
    return data;
  }
}

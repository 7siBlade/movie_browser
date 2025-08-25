import 'package:json_annotation/json_annotation.dart';
import 'package:movie_browser_v2/repositories/favorites/models/favorite_movie.dart';
import 'package:realm/realm.dart';

part 'movie.g.dart';

@JsonSerializable()
class MoviesResponse {
  final int page;
  final List<Movie> results;

  MoviesResponse({
    required this.page,
    required this.results,
  });

  factory MoviesResponse.fromJson(Map<String, dynamic> json) =>
      _$MoviesResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MoviesResponseToJson(this);
}

@JsonSerializable()
class Movie {
  const Movie(
      {required this.poster_path,
      required this.title,
      required this.overview,
      required this.release_date});

  factory Movie.fromJson(Map<String, dynamic> json) => _$MovieFromJson(json);

  final String poster_path;
  final String title;
  final String overview;
  final String release_date;

  Map<String, dynamic> toJson() => _$MovieToJson(this);

  FavoriteMovie toFavorite() =>
      FavoriteMovie(Uuid.v4().toString(), poster_path, title);
}

import 'package:dio/dio.dart';
import 'package:movie_browser_v2/api/models/movie.dart';
import 'package:retrofit/retrofit.dart';

part 'api.g.dart';

@RestApi(
    baseUrl:
        'https://api.themoviedb.org/3/movie/popular?api_key=79f2725e7a75abae0cfa74dc638093fc')
abstract class MovieApiClient {
  factory MovieApiClient(Dio dio, {String baseUrl}) = _MovieApiClient;

  @GET('')
  Future<MoviesResponse> getMovie();
}

import 'package:movie_browser_v2/repositories/favorites/models/models.dart';

abstract interface class FavoritesRepositoryInterfase {
  Future<List<FavoriteMovie>> getMovieList();
  Future<void> createOrDeleteMovie(FavoriteMovie movie);
}

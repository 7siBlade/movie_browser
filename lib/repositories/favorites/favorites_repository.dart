import 'package:movie_browser_v2/repositories/favorites/favorites_repository_interface.dart';
import 'package:movie_browser_v2/repositories/favorites/models/favorite_movie.dart';
import 'package:realm/realm.dart';

class FavoritesRepository implements FavoritesRepositoryInterfase {
  FavoritesRepository({required this.realm});

  final Realm realm;

  @override
  Future<List<FavoriteMovie>> getMovieList() async {
    return realm.all<FavoriteMovie>().toList();
  }

  @override
  Future<void> createOrDeleteMovie(FavoriteMovie movie) async {
    final movieList = realm.query<FavoriteMovie>("title == '${movie.title}'");
    if (movieList.isNotEmpty) {
      for (var e in movieList) {
        realm.write(() => realm.delete(e));
      }
      return;
    }
    realm.write(() => realm.add(movie));
  }
}

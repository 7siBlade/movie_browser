import 'package:realm/realm.dart';

part 'favorite_movie.realm.dart';

@RealmModel()
class _FavoriteMovie {
  @PrimaryKey()
  late String id;
  late String poster_path;
  late String title;
}

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_browser_v2/api/api.dart';
import 'package:movie_browser_v2/features/favorites/bloc/favorite_movies_bloc.dart';
import 'package:movie_browser_v2/features/home/view/view.dart';
import 'package:movie_browser_v2/features/list_movies/bloc/list_movies_bloc.dart';
import 'package:movie_browser_v2/repositories/favorites/favorites.dart';
import 'package:realm/realm.dart';

void main() {
  final config = Configuration.local([FavoriteMovie.schema]);
  final realm = Realm(config);
  runApp(MyApp(realm: realm));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key, required this.realm});
  final Realm realm;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => ListMoviesBloc(
                movieApiClient: MovieApiClient(Dio()),
                favoritesRepository: FavoritesRepository(realm: widget.realm)),
          ),
          BlocProvider(
            create: (context) => FavoriteMoviesBloc(
                favoritesRepository: FavoritesRepository(realm: widget.realm)),
          ),
        ],
        child: MaterialApp(
          title: 'Flutter Demo',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            useMaterial3: true,
          ),
          home: const HomeScreen(),
        ));
  }
}

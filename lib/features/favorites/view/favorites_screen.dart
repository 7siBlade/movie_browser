import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_browser_v2/features/favorites/bloc/favorite_movies_bloc.dart';
import 'package:movie_browser_v2/features/favorites/widgets/widgets.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  @override
  void initState() {
    BlocProvider.of<FavoriteMoviesBloc>(context).add(LoadFavoriteMovies());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.grey[200],
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: const Text("Favorite movie"),
          centerTitle: true,
        ),
        body: BlocBuilder<FavoriteMoviesBloc, FavoriteMoviesState>(
          builder: (context, state) {
            if (state is FavoriteMoviesLoaded) {
              return ListView.builder(
                itemCount: state.movie.length,
                padding: const EdgeInsets.only(top: 16),
                itemBuilder: (context, index) {
                  final movie = state.movie[index];
                  return FavoriteMovieCard(
                    urlImageMovie:
                        "https://image.tmdb.org/t/p/w500${movie.poster_path}",
                    titleMovie: movie.title,
                  );
                },
              );
            }
            return const CircularProgressIndicator();
          },
        ));
  }
}

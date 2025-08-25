import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_browser_v2/api/models/movie.dart';
import 'package:movie_browser_v2/features/details/widgets/widgets.dart';
import 'package:movie_browser_v2/features/favorites/bloc/favorite_movies_bloc.dart';
import 'package:movie_browser_v2/features/list_movies/bloc/list_movies_bloc.dart';

class MovieDetailScreen extends StatelessWidget {
  final Movie movie;

  const MovieDetailScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(movie.title),
        centerTitle: true,
      ),
      body: BlocBuilder<ListMoviesBloc, ListMoviesState>(
        bloc: BlocProvider.of<ListMoviesBloc>(context),
        builder: (context, state) {
          if (state is ListMoviesLoaded) {
            return DetailsScrollView(
              urlImageMovie:
                  "https://image.tmdb.org/t/p/w500${movie.poster_path}",
              titleMovie: movie.title,
              overview: movie.overview,
              isFavorite: state.isFavorite(movie.title),
              onTap: () {
                _toggleFavorite(context, movie);
              },
              data: movie.release_date,
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  void _toggleFavorite(BuildContext context, Movie movie) async {
    final movieListBloc = BlocProvider.of<ListMoviesBloc>(context);
    final favoriteMovieBloc = BlocProvider.of<FavoriteMoviesBloc>(context);

    final completer = Completer();
    movieListBloc.add(ToggleFavoriteMovie(movie: movie, completer: completer));
    await completer.future;
    favoriteMovieBloc.add(LoadFavoriteMovies());
  }
}

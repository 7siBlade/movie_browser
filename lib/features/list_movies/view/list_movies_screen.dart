import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_browser_v2/api/models/movie.dart';
import 'package:movie_browser_v2/features/details/view/view.dart';
import 'package:movie_browser_v2/features/favorites/bloc/favorite_movies_bloc.dart';
import 'package:movie_browser_v2/features/list_movies/bloc/list_movies_bloc.dart';
import 'package:movie_browser_v2/features/list_movies/widgets/widgets.dart';

class ListMoviesScreen extends StatefulWidget {
  const ListMoviesScreen({super.key});

  @override
  State<ListMoviesScreen> createState() => _ListMoviesScreenState();
}

class _ListMoviesScreenState extends State<ListMoviesScreen> {
  @override
  void initState() {
    BlocProvider.of<ListMoviesBloc>(context).add(SearchMovies());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.grey[200],
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: const Text("Movie Browser"),
          centerTitle: true,
        ),
        body: BlocBuilder<ListMoviesBloc, ListMoviesState>(
          bloc: BlocProvider.of<ListMoviesBloc>(context),
          builder: (context, state) {
            if (state is ListMoviesLoading) {
              const Center(child: CircularProgressIndicator());
            } else if (state is ListMoviesLoaded) {
              return ListView.builder(
                padding: const EdgeInsets.only(top: 16),
                itemCount: state.movies.length,
                itemBuilder: (context, index) {
                  final movie = state.movies[index];
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => MovieDetailScreen(movie: movie),
                        ),
                      );
                    },
                    child: MoviesCard(
                      isFavorite: state.isFavorite(movie.title),
                      onTap: () {
                        _toggleFavorite(context, movie);
                      },
                      urlImageMovie:
                          "https://image.tmdb.org/t/p/w500${movie.poster_path}",
                      titleMovie: movie.title,
                      shortDescriptionMovie: movie.overview,
                    ),
                  );
                },
              );
            } else if (state is ListMoviesFailuer) {
              return Center(child: Text(state.errore.toString()));
            }
            return const Center(child: CircularProgressIndicator());
          },
        ));
  }

  void _toggleFavorite(BuildContext context, Movie movie) async {
    final movieListBloc = BlocProvider.of<ListMoviesBloc>(context);
    final favoriteMovieBloc = BlocProvider.of<FavoriteMoviesBloc>(context);

    final completer = Completer();
    movieListBloc.add(ToggleFavoriteMovie(movie: movie, completer: completer));
    await completer.future;
    favoriteMovieBloc.add(LoadFavoriteMovies());

    // BlocProvider.of<ListMoviesBloc>(context)
    //     .add(ToggleFavoriteMovie(movie: movie));
  }
}

import 'dart:async';
import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:movie_browser_v2/api/api.dart';
import 'package:movie_browser_v2/api/models/movie.dart';
import 'package:movie_browser_v2/repositories/favorites/favorites.dart';

part 'list_movies_event.dart';
part 'list_movies_state.dart';

class ListMoviesBloc extends Bloc<ListMoviesEvent, ListMoviesState> {
  ListMoviesBloc(
      {required this.favoritesRepository, required this.movieApiClient})
      : super(ListMoviesInitial()) {
    on<SearchMovies>((event, emit) async {
      try {
        emit(ListMoviesLoading());
        final response = await movieApiClient.getMovie();
        List<Movie> movies = response.results;
        final favoriteMovie = await favoritesRepository.getMovieList();
        emit(ListMoviesLoaded(movies: movies, favoriteMovie: favoriteMovie));
      } catch (e) {
        emit(ListMoviesFailuer(e));
      }
    });
    on<ToggleFavoriteMovie>((event, emit) async {
      try {
        final prevState = state;
        if (prevState is! ListMoviesLoaded) {
          log("state is not ListMoviesLoaded");
          return;
        }
        await favoritesRepository.createOrDeleteMovie(event.movie.toFavorite());
        final favoriteMovie = await favoritesRepository.getMovieList();
        emit(prevState.copyWith(favoriteMovie: favoriteMovie));
      } catch (e) {
        emit(ListMoviesFailuer(e));
      } finally {
        event.completer?.complete();
      }
    });
  }
  final MovieApiClient movieApiClient;
  final FavoritesRepositoryInterfase favoritesRepository;
}

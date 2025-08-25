import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:movie_browser_v2/repositories/favorites/favorites.dart';

part 'favorite_movies_event.dart';
part 'favorite_movies_state.dart';

class FavoriteMoviesBloc
    extends Bloc<FavoriteMoviesEvent, FavoriteMoviesState> {
  FavoriteMoviesBloc({required this.favoritesRepository})
      : super(FavoriteMoviesInitial()) {
    on<LoadFavoriteMovies>((event, emit) async {
      try {
        emit(FavoriteMoviesLoading());
        final movie = await favoritesRepository.getMovieList();
        emit(FavoriteMoviesLoaded(movie: movie));
      } catch (e) {
        emit(FavoriteMoviesFailure(e));
      }
    });
  }
  final FavoritesRepositoryInterfase favoritesRepository;
}

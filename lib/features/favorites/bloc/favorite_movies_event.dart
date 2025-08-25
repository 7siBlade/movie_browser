part of 'favorite_movies_bloc.dart';

sealed class FavoriteMoviesEvent extends Equatable {
  const FavoriteMoviesEvent();

  @override
  List<Object> get props => [];
}

final class LoadFavoriteMovies extends FavoriteMoviesEvent {}

final class DeleteFavoriteMovie extends FavoriteMoviesEvent {
  const DeleteFavoriteMovie(this.movie);

  final FavoriteMovie movie;

  @override
  List<Object> get props => super.props..add(movie);
}

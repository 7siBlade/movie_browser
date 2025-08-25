part of 'favorite_movies_bloc.dart';

sealed class FavoriteMoviesState extends Equatable {
  const FavoriteMoviesState();

  @override
  List<Object> get props => [];
}

final class FavoriteMoviesInitial extends FavoriteMoviesState {}

final class FavoriteMoviesLoading extends FavoriteMoviesState {}

final class FavoriteMoviesLoaded extends FavoriteMoviesState {
  const FavoriteMoviesLoaded({required this.movie});

  final List<FavoriteMovie> movie;

  @override
  List<Object> get props => super.props..add(movie);
}

final class FavoriteMoviesFailure extends FavoriteMoviesState {
  const FavoriteMoviesFailure(this.error);
  final Object error;

  @override
  List<Object> get props => super.props..add(error);
}

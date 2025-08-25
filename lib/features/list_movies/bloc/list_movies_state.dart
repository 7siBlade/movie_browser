part of 'list_movies_bloc.dart';

sealed class ListMoviesState extends Equatable {
  const ListMoviesState();

  @override
  List<Object> get props => [];
}

final class ListMoviesInitial extends ListMoviesState {}

final class ListMoviesLoading extends ListMoviesState {}

final class ListMoviesLoaded extends ListMoviesState {
  const ListMoviesLoaded({required this.movies, required this.favoriteMovie});

  final List<Movie> movies;
  final List<FavoriteMovie> favoriteMovie;

  bool isFavorite(String movie) {
    return favoriteMovie.where((e) => e.title == movie).isEmpty;
  }

  @override
  List<Object> get props => super.props..addAll([movies, favoriteMovie]);
  ListMoviesLoaded copyWith(
      {List<Movie>? movies, List<FavoriteMovie>? favoriteMovie}) {
    return ListMoviesLoaded(
        movies: movies ?? this.movies,
        favoriteMovie: favoriteMovie ?? this.favoriteMovie);
  }
}

final class ListMoviesFailuer extends ListMoviesState {
  const ListMoviesFailuer(this.errore);
  final Object errore;

  @override
  List<Object> get props => super.props..add(errore);
}

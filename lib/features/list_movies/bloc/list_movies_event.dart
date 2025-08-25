part of 'list_movies_bloc.dart';

sealed class ListMoviesEvent extends Equatable {
  const ListMoviesEvent();

  @override
  List<Object?> get props => [];
}

class SearchMovies extends ListMoviesEvent {}

class ToggleFavoriteMovie extends ListMoviesEvent {
  const ToggleFavoriteMovie({required this.movie, this.completer});
  final Movie movie;
  final Completer? completer;

  @override
  List<Object?> get props => super.props..addAll([movie, completer]);
}

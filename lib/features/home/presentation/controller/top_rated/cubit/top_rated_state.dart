part of 'top_rated_cubit.dart';

@immutable
sealed class TopRatedState {}

final class TopRatedInitial extends TopRatedState {}
final class TopRatedSucess extends TopRatedState {
  final topRatedModel movies;
  TopRatedSucess(this.movies);
}
final class TopRatedLoading extends TopRatedState {}
final class TopRatedFailure extends TopRatedState {
  final String message;
  TopRatedFailure(this.message);
}


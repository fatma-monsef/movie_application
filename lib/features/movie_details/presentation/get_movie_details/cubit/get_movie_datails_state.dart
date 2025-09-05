part of 'get_movie_datails_cubit.dart';

@immutable
sealed class GetMovieDatailsState {}

final class GetMovieDatailsInitial extends GetMovieDatailsState {}
final class GetMovieDatailsISucess extends GetMovieDatailsState {
  final MovieDetailsModel  movieDetailsModel;
  GetMovieDatailsISucess(this.movieDetailsModel);
}
final class GetMovieDatailsLoading extends GetMovieDatailsState {}
final class GetMovieDatailsFailure extends GetMovieDatailsState {
  final String message;
  GetMovieDatailsFailure(this.message);
}

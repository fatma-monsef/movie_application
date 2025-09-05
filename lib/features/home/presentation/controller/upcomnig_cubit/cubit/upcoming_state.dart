part of 'upcoming_cubit.dart';

@immutable
sealed class UpcomingState {}

final class UpcomingInitial extends UpcomingState {}
final class UpcomingSucess extends UpcomingState {
  final UpcomingMoviesModel movies;
  UpcomingSucess(this.movies);
}
final class UpcomingFailure extends UpcomingState {
  final String message;
  UpcomingFailure(this.message);
}
final class UpcomingLoading extends UpcomingState {}

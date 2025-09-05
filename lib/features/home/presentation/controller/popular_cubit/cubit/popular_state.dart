part of 'popular_cubit.dart';

@immutable
sealed class PopularState {}

final class PopularInitial extends PopularState {}
final class PopularSucess extends PopularState {
  final PopularModel movies;
  PopularSucess(this.movies);
}
final class PopularFailure extends PopularState {
  final String message;
  PopularFailure(this.message);
}
final class PopularLoading extends PopularState {}


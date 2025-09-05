part of 'now_played_cubit.dart';

@immutable
sealed class NowPlayedState {}

final class NowPlayedInitial extends NowPlayedState {}
final class NowPlayedSucess extends NowPlayedState {
   final NowPlayingResponse movies;
   NowPlayedSucess(this.movies);
}
final class NowPlayedLoading extends NowPlayedState {}
final class NowPlayedFailure extends NowPlayedState {
  final String message;
  NowPlayedFailure(this.message);
}


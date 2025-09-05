part of 'slider_controller_cubit.dart';

@immutable
sealed class SliderControllerState {}

final class SliderControllerInitial extends SliderControllerState {}
final class SliderControllerSucess extends SliderControllerState {
  final List <String> images;
  SliderControllerSucess(this.images);
}
final class SliderControllerLoading extends SliderControllerState {}
final class SliderControllerFailure extends SliderControllerState {
  final String message;
  SliderControllerFailure(this.message);
}

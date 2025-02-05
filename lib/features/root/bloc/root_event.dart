part of 'root_bloc.dart';

@immutable
sealed class RootEvent {}

final class OnBottomTapChangeEvent extends RootEvent {
  final int activeIndex;
  OnBottomTapChangeEvent(this.activeIndex);
}

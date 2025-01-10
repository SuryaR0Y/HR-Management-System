part of 'dashboard_bloc.dart';

@immutable
sealed class DashboardEvent {}

final class OnBottomTapChangeEvent extends DashboardEvent {
  final int activeIndex;
  OnBottomTapChangeEvent(this.activeIndex);
}

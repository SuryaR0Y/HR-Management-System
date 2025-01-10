part of 'dashboard_bloc.dart';

@immutable
sealed class DashboardState {}

final class DashboardInitial extends DashboardState {}

final class BottomActiveIndexState extends DashboardState {
  final int index;
  BottomActiveIndexState(this.index);
}

part of 'dashboard_bloc.dart';

@immutable
sealed class DashboardState {}

class DashboardInitial extends DashboardState {}

final class DashboardLoaded extends DashboardState {
  final List<News> newsList;
  final List<Tips> tipsList;
  DashboardLoaded(this.newsList, this.tipsList);
}

final class DashboardError extends DashboardState {
  final String error;
  DashboardError(this.error);
}

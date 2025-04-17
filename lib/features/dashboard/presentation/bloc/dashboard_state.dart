part of 'dashboard_bloc.dart';

@immutable
sealed class DashboardState {}

class DashboardInitial extends DashboardState {}

class DashboardLoading extends DashboardState {}

final class DashboardLoaded extends DashboardState {
  final List<News> newsList;
  final List<Tips> tipsList;
  DashboardLoaded(this.newsList, this.tipsList);
}

final class TipsError extends DashboardState {
  final String error;
  TipsError(this.error);
}

final class NewsError extends DashboardState {
  final String error;
  NewsError(this.error);
}

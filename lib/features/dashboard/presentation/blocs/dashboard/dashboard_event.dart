part of 'dashboard_bloc.dart';

@immutable
sealed class DashboardEvent extends Equatable {
  const DashboardEvent();
  @override
  List<Object> get props => [];
}

class DashboardLoadEvent extends DashboardEvent {}

class FetchNotificationEvent extends DashboardEvent {}

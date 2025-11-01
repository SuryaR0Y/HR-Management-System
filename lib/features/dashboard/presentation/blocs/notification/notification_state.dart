part of 'notification_bloc.dart';

sealed class NotificationState extends Equatable {
  const NotificationState();

  @override
  List<Object> get props => [];
}

class NotificationInitial extends NotificationState {}

class NotificationLoading extends NotificationState {
  final bool isRefresh;
  const NotificationLoading({this.isRefresh = false});
  @override
  List<Object> get props => [isRefresh];
}

class NotificationLoaded extends NotificationState {
  final List<Notifications> items;
  final bool isLastPage;
  final int pageKey;

  const NotificationLoaded({
    required this.isLastPage,
    required this.items,
    required this.pageKey,
  });
  @override
  List<Object> get props => [items, isLastPage];
}

class NotificationError extends NotificationState {
  final String message;
  const NotificationError(this.message);
}

class MarkAllReadLoaded extends NotificationState {
  final String? message;
  const MarkAllReadLoaded(this.message);
}

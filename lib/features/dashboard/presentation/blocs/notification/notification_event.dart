part of 'notification_bloc.dart';

sealed class NotificationEvent extends Equatable {
  const NotificationEvent();

  @override
  List<Object> get props => [];
}

class FetchNotificationListEvent extends NotificationEvent {
  final int pageKey;
  final bool refresh;
  const FetchNotificationListEvent(
      {required this.pageKey, this.refresh = false});

  @override
  List<Object> get props => [pageKey, refresh];
}

class MarkAllReadEvent extends NotificationEvent {}

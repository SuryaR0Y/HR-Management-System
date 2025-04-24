part of 'notification_count_bloc.dart';

sealed class NotificationCountState extends Equatable {
  const NotificationCountState();

  @override
  List<Object> get props => [];
}

final class NotificationCountLoading extends NotificationCountState {}

final class NotificationCount extends NotificationCountState {
  final int count;
  const NotificationCount(this.count);
}

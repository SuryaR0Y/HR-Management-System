import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hrmware/features/dashboard/domain/entities/notifications.dart';
import 'package:hrmware/features/dashboard/domain/usecases/notifications_usecase.dart';

part 'notification_event.dart';
part 'notification_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final NotificationsUseCase _notificationsUseCase;
  NotificationBloc(this._notificationsUseCase) : super(NotificationInitial()) {
    on<FetchNotificationListEvent>(_onFetchNotificationListEvent);
  }

  Future<void> _onFetchNotificationListEvent(
      FetchNotificationListEvent event, Emitter emit) async {
    try {
      if (event.pageKey == 1) {
        emit(NotificationLoading(isRefresh: event.refresh));
      }
      final result = await _notificationsUseCase.execute(event.pageKey);
      final items =
          result.fold((failure) => throw failure, (success) => success);

      final isLastPage = items.length < 5;

      if (event.pageKey == 1) {
        emit(NotificationLoaded(items: items, isLastPage: isLastPage));
      } else {
        final currentState = state as NotificationLoaded;
        emit(NotificationLoaded(
            items: [...currentState.items, ...items], isLastPage: isLastPage));
      }
    } catch (error) {
      emit(NotificationError(error.toString()));
    }
  }
}

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/features/dashboard/domain/entities/notifications.dart';
import 'package:hrmware/features/dashboard/domain/usecases/mark_all_read_usecase.dart';
import 'package:hrmware/features/dashboard/domain/usecases/notifications_usecase.dart';

part 'notification_event.dart';
part 'notification_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final NotificationsUseCase _notificationsUseCase;
  final MarkAllReadUseCase _markAllReadUseCase;
  NotificationBloc(this._notificationsUseCase, this._markAllReadUseCase) : super(NotificationInitial()) {
    on<FetchNotificationListEvent>(_onFetchNotificationListEvent);
    on<MarkAllReadEvent>(_onMarkAllReadEvent);
  }

  Future<void> _onFetchNotificationListEvent(FetchNotificationListEvent event, Emitter emit) async {
    try {
      if (event.pageKey == 1) {
        emit(NotificationLoading(isRefresh: event.refresh));
      }
      final result = await _notificationsUseCase.execute(event.pageKey);
      final items = result.fold((failure) => throw failure, (success) => success);

      final isLastPage = items.length < 5;

      if (event.pageKey == 1) {
        emit(NotificationLoaded(items: items, isLastPage: isLastPage));
      } else {
        final currentState = state as NotificationLoaded;
        emit(NotificationLoaded(items: [...currentState.items, ...items], isLastPage: isLastPage));
      }
    } catch (error) {
      emit(NotificationError(error.toString()));
    }
  }

  Future<void> _onMarkAllReadEvent(MarkAllReadEvent event, Emitter emit) async {
    final result = await _markAllReadUseCase.execute();

    result.fold(
      (failure) => emit(NotificationError(failure.message.toString())),
      (success) => emit(const MarkAllReadLoaded(StringConstants.notificationsRead)),
    );
  }
}

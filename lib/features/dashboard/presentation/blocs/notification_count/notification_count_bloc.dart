import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hrmware/features/dashboard/domain/usecases/notification_count_usecase.dart';

part 'notification_count_event.dart';
part 'notification_count_state.dart';

class NotificationCountBloc
    extends Bloc<NotificationCountEvent, NotificationCountState> {
  final NotificationCountUseCase _notificationCountUseCase;
  NotificationCountBloc(this._notificationCountUseCase)
      : super(NotificationCountLoading()) {
    on<NotificationCountLoadEvent>(_onNotificationCountLoadEvent);
  }

  Future<void> _onNotificationCountLoadEvent(NotificationCountLoadEvent event,
      Emitter<NotificationCountState> emit) async {
    final result = await _notificationCountUseCase.execute();

    result.fold(
      (failure) => emit(const NotificationCount(0)),
      (success) => emit(NotificationCount(success)),
    );
  }
}

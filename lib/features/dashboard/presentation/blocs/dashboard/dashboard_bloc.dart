import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hrmware/features/dashboard/domain/entities/news.dart';
import 'package:hrmware/features/dashboard/domain/entities/notifications.dart';
import 'package:hrmware/features/dashboard/domain/entities/tips.dart';
import 'package:hrmware/features/dashboard/domain/usecases/news_usecase.dart';
import 'package:hrmware/features/dashboard/domain/usecases/notification_count_usecase.dart';
import 'package:hrmware/features/dashboard/domain/usecases/notifications_usecase.dart';
import 'package:hrmware/features/dashboard/domain/usecases/tips_usecase.dart';
import 'package:meta/meta.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final NewsUseCase newsUseCase;
  final TipsUseCase tipsUseCase;
  final NotificationCountUseCase notificationCountUseCase;
  final NotificationsUseCase notificationsUseCase;

  DashboardBloc({
    required this.newsUseCase,
    required this.tipsUseCase,
    required this.notificationCountUseCase,
    required this.notificationsUseCase,
  }) : super(DashboardInitial()) {
    on<DashboardLoadEvent>(_onDashboardLoadEvent);
  }

  Future<void> _onDashboardLoadEvent(
      DashboardLoadEvent event, Emitter<DashboardState> emit) async {
    final newsResult = await newsUseCase.execute();
    final tipsResult = await tipsUseCase.execute();

    if (newsResult.isRight() && tipsResult.isRight()) {
      emit(DashboardLoaded(
          newsResult.getOrElse(() => []), tipsResult.getOrElse(() => [])));
    } else {
      newsResult.fold((l) => emit(DashboardError(l.message)), (_) => {});
      tipsResult.fold((l) => emit(DashboardError(l.message)), (_) => {});
    }
  }
}

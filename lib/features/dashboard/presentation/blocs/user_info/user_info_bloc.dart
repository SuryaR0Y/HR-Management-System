import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hrmware/features/dashboard/domain/entities/user_info.dart';
import 'package:hrmware/features/dashboard/domain/usecases/user_info_usecase.dart';

part 'user_info_event.dart';
part 'user_info_state.dart';

class UserInfoBloc extends Bloc<UserInfoEvent, UserInfoState> {
  final UserInfoUseCase userInfoUseCase;
  UserInfoBloc({required this.userInfoUseCase}) : super(UserInfoInitial()) {
    on<FetchUserInfoEvent>(_onFetchUserInfoEvent);
  }

  void _onFetchUserInfoEvent(FetchUserInfoEvent event, emit) async {
    emit(UserInfoLoading());

    final result = await userInfoUseCase.execute();

    result.fold(
      (failure) => emit(UserInfoError(failure.message)),
      (success) => emit(UserInfoLoaded(userInfo: success)),
    );
  }
}

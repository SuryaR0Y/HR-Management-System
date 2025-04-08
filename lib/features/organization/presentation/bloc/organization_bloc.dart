import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hrmware/features/organization/domain/entities/policy.dart';
import 'package:hrmware/features/organization/domain/usecases/terms_condition_usecase.dart';
import 'package:meta/meta.dart';

part 'organization_event.dart';
part 'organization_state.dart';

class OrganizationBloc extends Bloc<OrganizationEvent, OrganizationState> {
  final TermsConditionUseCase _termsConditionUseCase;
  OrganizationBloc(this._termsConditionUseCase) : super(OrganizationInitial()) {
    on<TermsAndConditionEvent>(_onTermsAndConditionEvent);
  }

  Future<void> _onTermsAndConditionEvent(
      TermsAndConditionEvent event, Emitter<OrganizationState> emit) async {
    emit(OrganizationLoading());

    final result =
        await _termsConditionUseCase.execute(event.itemNo, event.pageNo);
    print(result);
    result.fold(
      (failure) => emit(OrganizationError(failure.toString())),
      (success) => emit(TermsAndConditionSuccess(success)),
    );
  }
}

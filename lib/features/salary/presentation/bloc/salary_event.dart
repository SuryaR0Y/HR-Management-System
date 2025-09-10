part of 'salary_bloc.dart';

sealed class SalaryEvent extends Equatable {
  const SalaryEvent();

  @override
  List<Object> get props => [];
}

class FetchSalaryListEvent extends SalaryEvent {
  final int pageKey;
  final bool refresh;
  const FetchSalaryListEvent({required this.pageKey, this.refresh = false});

  @override
  List<Object> get props => [pageKey, refresh];
}

class FetchSalaryDetails extends SalaryEvent {
  final String salaryDetailsId;

  const FetchSalaryDetails({required this.salaryDetailsId});

  @override
  List<Object> get props => [salaryDetailsId];
}

class DownloadPaySlipEvent extends SalaryEvent {
  final String salaryDetailsId;
  final String fileResponseType;
  final String response;

  const DownloadPaySlipEvent(this.salaryDetailsId, this.fileResponseType, this.response);
}

part of 'holiday_bloc.dart';

sealed class HolidayEvent extends Equatable {
  const HolidayEvent();

  @override
  List<Object> get props => [];
}

class FetchHolidayEvent extends HolidayEvent {
  final int pageKey;
  final int year;
  final bool refresh;
  const FetchHolidayEvent({required this.pageKey, required this.year, this.refresh = false});

  @override
  List<Object> get props => [pageKey, refresh];
}

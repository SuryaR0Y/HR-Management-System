part of 'holiday_bloc.dart';

sealed class HolidayState extends Equatable {
  const HolidayState();

  @override
  List<Object> get props => [];
}

final class HolidayInitial extends HolidayState {}

class HolidayLoading extends HolidayState {
  final bool isRefresh;

  const HolidayLoading({this.isRefresh = false});

  @override
  List<Object> get props => [isRefresh];
}

class HolidayLoaded extends HolidayState {
  final List<Holiday> items;
  final bool isLastPage;
  final int pageKey;

  const HolidayLoaded({
    required this.items,
    required this.isLastPage,
    required this.pageKey,
  });

  @override
  List<Object> get props => [items, isLastPage];
}

class HolidayError extends HolidayState {
  final String message;

  const HolidayError({required this.message});

  @override
  List<Object> get props => [message];
}

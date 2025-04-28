import 'package:equatable/equatable.dart';

class Timings extends Equatable {
  final String? inTime;
  final String? outTime;
  final String? date;
  final String? punchOutDate;

  const Timings({
    this.inTime,
    this.outTime,
    this.date,
    this.punchOutDate,
  });

  @override
  List<Object?> get props => [inTime, outTime, date, punchOutDate];
}

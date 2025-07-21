import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/attendance/presentation/bloc/attendance_bloc.dart';
import 'package:hrmware/features/attendance/presentation/widget/time_sheet_calendar.dart';
import 'package:hrmware/features/attendance/presentation/widget/time_sheet_day_view.dart';

class TimeSheet extends StatefulWidget {
  const TimeSheet({super.key});

  @override
  State<TimeSheet> createState() => _TimeSheetState();
}

class _TimeSheetState extends State<TimeSheet> {
  late final AttendanceBloc attendanceBloc;

  void _showBottomBar(BuildContext context, DateTime selectedDay) {
    print(selectedDay.toString());
    Helper.showBottomModal(
        context,
        TimeSheetDayView(
          selectedDay: selectedDay,
        ));
  }

  @override
  void initState() {
    attendanceBloc = context.read<AttendanceBloc>();
    attendanceBloc.add(GetTimeSheetEvent(DateTime.now().month));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacing15),
      child: Column(
        children: [
          TimeSheetCalendar(
            onDaySelected: (selectedDay) => _showBottomBar(context, selectedDay),
          ),
        ],
      ),
    );
  }
}

import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/attendance/presentation/bloc/attendance_bloc.dart';
import 'package:table_calendar/table_calendar.dart';

class TimeSheetCalendar extends StatefulWidget {
  const TimeSheetCalendar({super.key, required this.onDaySelected});

  final void Function(DateTime date) onDaySelected;

  @override
  State<TimeSheetCalendar> createState() => _TimeSheetCalendarState();
}

class _TimeSheetCalendarState extends State<TimeSheetCalendar> {
  Random random = Random();

  DateTime _focusedDay = DateTime.now();

  DateTime? _selectedDay;

  late final AttendanceBloc attendanceBloc;

  @override
  void initState() {
    attendanceBloc = context.read<AttendanceBloc>();
    attendanceBloc.add(GetTimeSheetEvent(DateTime.now().month, DateTime.now().year));

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return TableCalendar(
        selectedDayPredicate: (day) {
          return isSameDay(_selectedDay, day);
        },
        onDaySelected: (selectedDay, focusedDay) {
          widget.onDaySelected(selectedDay);
          setState(() {
            _selectedDay = selectedDay;
            _focusedDay = focusedDay;
          });
        },
        enabledDayPredicate: (day) {
          return day.month == _focusedDay.month;
        },
        onPageChanged: (focusedDay) {
          setState(() {
            _focusedDay = focusedDay;
            attendanceBloc.add(GetTimeSheetEvent(focusedDay.month, focusedDay.year));
          });
        },
        // calendarBuilders: CalendarBuilders(
        //   markerBuilder: (context, day, events) => Container(
        //     padding: const EdgeInsets.all(4),
        //     decoration: BoxDecoration(color: context.colorScheme.surface, shape: BoxShape.circle),
        //     child: Text(
        //       " 9H\n${random.nextInt(50) + 10}M",
        //       style: TextStyle(fontSize: AppConstants.size16, color: context.colorScheme.secondary, fontWeight: FontWeight.bold),
        //     ),
        //   ),
        // ),
        calendarStyle: CalendarStyle(
          // isTodayHighlighted: _selectedDay == null ? true : false,
          isTodayHighlighted: true,
          defaultTextStyle: TextStyle(color: context.colorScheme.primary),
          todayDecoration: BoxDecoration(shape: BoxShape.circle, color: context.colorScheme.secondary),
          selectedDecoration: BoxDecoration(shape: BoxShape.circle, color: context.colorScheme.primaryFixed),
          markersAlignment: Alignment.bottomRight,
          weekNumberTextStyle: context.textTheme.bodyMedium!.copyWith(color: context.colorScheme.primary),
          weekendTextStyle: context.textTheme.bodyMedium!.copyWith(color: context.colorScheme.error),
        ),
        headerStyle: HeaderStyle(
            formatButtonVisible: false,
            titleCentered: true,
            titleTextStyle: context.textTheme.bodyMedium!.copyWith(color: context.colorScheme.secondary)),
        focusedDay: _focusedDay,
        firstDay: DateTime.utc(2020),
        lastDay: DateTime.utc(2030));
  }
}

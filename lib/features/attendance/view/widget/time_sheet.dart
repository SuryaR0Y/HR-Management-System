import 'dart:math';

import 'package:flutter/material.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:table_calendar/table_calendar.dart';

class TimeSheet extends StatelessWidget {
  const TimeSheet({super.key});

  @override
  Widget build(BuildContext context) {
    Random random = Random();

    return TableCalendar(
        calendarBuilders: CalendarBuilders(
          markerBuilder: (context, day, events) => Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
                color: Colors.amber, shape: BoxShape.circle),
            child: Text(
              " 9H\n${random.nextInt(50) + 10}M",
              style: TextStyle(fontSize: 5, color: context.colorScheme.primary),
            ),
          ),
        ),
        calendarStyle: CalendarStyle(
            markersAlignment: Alignment.bottomRight,
            weekNumberTextStyle: context.textTheme.bodyMedium!,
            weekendTextStyle: context.textTheme.bodyMedium!
                .copyWith(color: context.colorScheme.error)),
        headerStyle: HeaderStyle(
            formatButtonVisible: false,
            titleCentered: true,
            titleTextStyle: context.textTheme.titleMedium!),
        focusedDay: DateTime.now(),
        firstDay: DateTime.utc(2010),
        lastDay: DateTime.utc(2030));
  }
}

import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/features/attendance/view/widget/time_sheet_calendar.dart';

class TimeSheet extends StatelessWidget {
  const TimeSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: AppConstants.spacingSmall),
      child: TimeSheetCalendar(),
    );
  }
}

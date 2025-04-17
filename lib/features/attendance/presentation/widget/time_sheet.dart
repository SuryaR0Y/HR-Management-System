import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/attendance/presentation/widget/time_sheet_calendar.dart';
import 'package:hrmware/features/attendance/presentation/widget/time_sheet_day_view.dart';

class TimeSheet extends StatelessWidget {
  const TimeSheet({super.key});
  void _showBottomBar(BuildContext context) {
    Helper.showBottomModal(context, const TimeSheetDayView());
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacing15),
      child: Column(
        children: [
          TimeSheetCalendar(
            onDaySelected: () => _showBottomBar(context),
          ),
        ],
      ),
    );
  }
}

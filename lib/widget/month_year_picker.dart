import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';

class MonthYearPicker extends StatefulWidget {
  final String month;
  final String year;
  final void Function()? prevMonth;
  final void Function()? nextMonth;

  const MonthYearPicker({
    super.key,
    required this.month,
    required this.year,
    this.prevMonth,
    this.nextMonth,
  });

  @override
  State<MonthYearPicker> createState() => _MonthYearPickerState();
}

class _MonthYearPickerState extends State<MonthYearPicker> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: ColorPalette.label.withValues(alpha: 0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
              onTap: widget.prevMonth,
              child: const Icon(
                Icons.chevron_left,
                color: ColorPalette.label,
              )),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.month,
                style: context.textTheme.headlineSmall?.copyWith(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Text(
                widget.year,
                style: context.textTheme.labelSmall?.copyWith(fontSize: 14, color: ColorPalette.label),
              ),
            ],
          ),
          InkWell(
              onTap: widget.nextMonth,
              child: const Icon(
                Icons.chevron_right,
                color: ColorPalette.label,
              )),
        ],
      ),
    );
  }
}

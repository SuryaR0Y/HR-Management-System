import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/attendance/data/models/task_model.dart';
import 'package:intl/intl.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

class Helper {
  static String getFormattedDate(String date) {
    final parsedDate = DateTime.tryParse(date);
    if (parsedDate != null) {
      return DateFormat('dd-MM-yyyy').format(parsedDate);
    } else {
      return 'Invalid Date';
    }
  }

  static String get currentTime => DateFormat('hh:mm a').format(DateTime.now());

  static List<Color>? generateTaskColor(List<TaskModel> data, Color defaultColor) => data.map((item) {
        if (item.status == "In Progress") {
          return Colors.deepOrangeAccent;
        } else if (item.status == "Completed") {
          return Colors.green;
        } else if (item.status == "Not Started") {
          return Colors.lightBlue;
        } else if (item.status == "Started working") {
          return Colors.amber;
        } else {
          return defaultColor;
        }
      }).toList();

  static Color? statusBackgroundColor(String status) {
    if (status == "in progress") {
      return Colors.deepOrangeAccent;
    } else if (status == "completed") {
      return Colors.green;
    } else {
      return ColorPalette.primaryFixed;
    }
  }

  static showBottomModal(BuildContext ctx, Widget widget) => showMaterialModalBottomSheet(
        backgroundColor: Colors.transparent,
        useRootNavigator: true,
        duration: const Duration(milliseconds: 300),
        context: ctx,
        builder: (context) => BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 1.5, sigmaY: 1.5),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                  decoration: BoxDecoration(
                      color: context.colorScheme.surface,
                      borderRadius:
                          const BorderRadius.only(topLeft: Radius.circular(AppConstants.radius8), topRight: Radius.circular(AppConstants.radius8))),
                  constraints: BoxConstraints(maxHeight: context.height * .85),
                  child: widget),
            ],
          ),
        ),
      );

  // Date Format Example : 28-04-2025
  static String get currentDate => getFormattedDate(DateTime.now().toString());

  static String convertTo24HourFormat(String time12Hour) {
    try {
      // Try parsing as 12-hour format (e.g., "3:43 PM")
      final timeFormat = DateFormat('h:mm a');
      final dateTime = timeFormat.parse(time12Hour);
      final hourFormat = DateFormat('HH:mm:ss');
      return hourFormat.format(dateTime);
    } catch (e) {
      try {
        // Fallback to 24-hour format (e.g., "15:43")
        final timeFormat = DateFormat('HH:mm');
        final dateTime = timeFormat.parse(time12Hour);
        final hourFormat = DateFormat('HH:mm:ss');
        return hourFormat.format(dateTime);
      } catch (e) {
        throw FormatException('Invalid time format: $time12Hour. Expected formats: "h:mm a" (e.g., "3:43 PM") or "HH:mm" (e.g., "15:43")');
      }
    }
  }

  // Convert "01-01-2025" to 2025-01-01 00:00:00.000Z
  static DateTime parseCustomDate(String dateStr) {
    final parts = dateStr.split('-');
    final day = int.parse(parts[0]);
    final month = int.parse(parts[1]);
    final year = int.parse(parts[2]);

    return DateTime.utc(year, month, day);
  }

  static String convertToYYYYMMDD(String dateStr) {
    // Parse the original date string
    DateTime parsedDate = DateFormat("dd-MM-yyyy").parse(dateStr);

    // Format into yyyy-MM-dd
    return DateFormat("yyyy-MM-dd").format(parsedDate);
  }

  static String removeHtmlTags(String htmlString) {
    final tagRegExp = RegExp(r"<[^>]*>", multiLine: true, caseSensitive: true);
    String plainText = htmlString.replaceAll(tagRegExp, "");

    plainText = plainText.replaceAll("&nbsp;", " ");
    plainText = plainText.replaceAll("&amp;", "&");
    plainText = plainText.replaceAll("&lt;", "<");
    plainText = plainText.replaceAll("&gt;", ">");
    plainText = plainText.replaceAll("&quot;", '"');
    plainText = plainText.replaceAll("&#39;", "'");

    return plainText.trim();
  }
}

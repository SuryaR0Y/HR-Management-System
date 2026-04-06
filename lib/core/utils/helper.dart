import 'dart:convert';
import 'dart:ui';

import 'package:firebase_app_installations/firebase_app_installations.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/attendance/data/models/task_model.dart';
import 'package:intl/intl.dart';

class Helper {
  static String getFormattedDate(String date) {
    final parsedDate = DateTime.tryParse(date);
    if (parsedDate != null) {
      return DateFormat('dd-MM-yyyy').format(parsedDate);
    } else {
      return '';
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

  static showBottomModal(BuildContext ctx, Widget widget) => showModalBottomSheet(
    backgroundColor: Colors.transparent,
    useRootNavigator: true,
    isDismissible: true,
    // duration: const Duration(milliseconds: 300),
    enableDrag: true,
    isScrollControlled: true,
    context: ctx,
    builder: (context) => BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 1.5, sigmaY: 1.5),
      child: Container(
        decoration: BoxDecoration(
          color: context.colorScheme.surface,
          borderRadius: const BorderRadius.only(topLeft: Radius.circular(AppConstants.radius8), topRight: Radius.circular(AppConstants.radius8)),
        ),
        constraints: BoxConstraints(maxHeight: context.height * .85),
        child: widget,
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

  static String convertToYYYYMMDD(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) {
      return "";
    }

    try {
      DateTime parsedDate = DateFormat("dd-MM-yyyy").parse(dateStr);
      return DateFormat("yyyy-MM-dd").format(parsedDate);
    } catch (e) {
      // In case of invalid format, also return empty string
      return "";
    }
  }

  // 12-12-2025 to 2025-12
  static String convertToYYYYMM(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return '';

    try {
      final parsedDate = DateFormat("dd-MM-yyyy").parse(dateStr);
      return DateFormat("yyyy-MM").format(parsedDate);
    } catch (e) {
      return '';
    }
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

  /// Extracts the time part (HH:mm) from a 12-hour format string like "03:05 PM"
  static String extractTime(String input) {
    final date = DateFormat("hh:mm a").parse(input);
    return DateFormat("hh:mm").format(date);
  }

  /// Extracts the meridiem (AM/PM) from a 12-hour format string like "03:05 PM"
  static String extractMeridiem(String input) {
    final date = DateFormat("hh:mm a").parse(input);
    return DateFormat("a").format(date);
  }

  /// Take inputs inTime and outTime as String and returns the difference
  static String getTimeDifference(String inTime, String outTime) {
    final format = DateFormat("hh:mm a");

    final DateTime inDateTime = format.parse(inTime);
    DateTime outDateTime = format.parse(outTime);

    // Handle case where outTime is past midnight (next day)
    if (outDateTime.isBefore(inDateTime)) {
      outDateTime = outDateTime.add(const Duration(days: 1));
    }

    final duration = outDateTime.difference(inDateTime);

    final hours = duration.inHours;
    final minutes = duration.inMinutes % 60;

    if (hours > 0 && minutes > 0) {
      return "${hours}h ${minutes}m";
    } else if (hours > 0) {
      return "${hours}h";
    } else {
      return "${minutes}m";
    }
  }

  static int monthStringToInt(String month) {
    final months = {
      'January': 1,
      'February': 2,
      'March': 3,
      'April': 4,
      'May': 5,
      'June': 6,
      'July': 7,
      'August': 8,
      'September': 9,
      'October': 10,
      'November': 11,
      'December': 12,
    };

    return months[month] ?? 0; // returns 0 if not found
  }

  static String capitalizeFirstLetter(String input) {
    if (input.trim().isEmpty) return input;

    final trimmed = input.trim();
    return trimmed[0].toUpperCase() + trimmed.substring(1).toLowerCase();
  }

  static String timeAgo(String dateTimeString) {
    DateTime givenTime;

    try {
      givenTime = DateTime.parse(dateTimeString);
    } catch (e) {
      givenTime = DateFormat("yyyy-MM-dd HH:mm:ss").parse(dateTimeString);
    }

    final now = DateTime.now();
    final diff = now.difference(givenTime);

    if (diff.inSeconds < 60) {
      return "${diff.inSeconds}s ago";
    } else if (diff.inMinutes < 60) {
      return "${diff.inMinutes}m ago";
    } else if (diff.inHours < 24) {
      return "${diff.inHours}h ago";
    } else if (diff.inDays < 7) {
      return "${diff.inDays}d ago";
    } else if (diff.inDays < 30) {
      return "${(diff.inDays / 7).floor()}w ago";
    } else if (diff.inDays < 365) {
      return "${(diff.inDays / 30).floor()}mo ago";
    } else {
      return "${(diff.inDays / 365).floor()}y ago";
    }
  }

  static String encodeFromImageToBase4(List<int> imageByte) {
    String base64String = base64Encode(imageByte);

    return base64String;
  }

  static List<int> decodeFromBase64toImage(String base64String) {
    List<int> imageByte = base64.decode(base64String);

    return imageByte;
  }

  // Get Device Id or FID
  static Future<String> getDeviceId() async {
    final deviceId = await FirebaseInstallations.instance.getId();

    return deviceId;
  }

  static Future<String> getFcmToken() async {
    final fcmToken = await FirebaseMessaging.instance.getToken();

    return fcmToken ?? '';
  }
}

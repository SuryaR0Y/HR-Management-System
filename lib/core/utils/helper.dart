import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:intl/intl.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

class Helper {
  static String get todayDate =>
      DateFormat('dd-MM-yyyy').format(DateTime.now());
  static String get currentTime => DateFormat('hh:mm a').format(DateTime.now());

  static List<Color>? generateTaskColor(
          List<Map<String, dynamic>> data, Color defaultColor) =>
      data.map((item) {
        if (item['taskStatus'] == "In Progress") {
          return Colors.deepOrangeAccent;
        } else if (item['taskStatus'] == "Completed") {
          return Colors.green;
        } else {
          return defaultColor;
        }
      }).toList();

  static Color? statusBackgroundColor(String status) {
    if (status == "In Progress") {
      return Colors.deepOrangeAccent;
    } else if (status == "Completed") {
      return Colors.green;
    } else {
      return null;
    }
  }

  static showBottomModal(BuildContext ctx, Widget widget) =>
      showMaterialModalBottomSheet(
        backgroundColor: ctx.colorScheme.surface,
        duration: const Duration(seconds: 1),
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(AppConstants.radiusLarge),
                topRight: Radius.circular(AppConstants.radiusLarge))),
        context: ctx,
        builder: (context) => Container(
            constraints: BoxConstraints(maxHeight: context.height * .85),
            child: widget),
      );
}

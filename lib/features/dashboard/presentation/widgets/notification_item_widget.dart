import 'package:flutter/material.dart';
import 'package:hrmware/core/theme/app_colors.dart';

class NotificationItemWidget extends StatelessWidget {
  const NotificationItemWidget(
      {super.key,
      required this.icon,
      required this.title,
      this.subtitle,
      this.date,
      this.time});
  final IconData icon;
  final String title;
  final String? subtitle;
  final String? date;
  final String? time;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(5))),
      color: AppColors.secondaryBackgroundColor,
      child: ListTile(
        leading: Icon(icon),
        title: Text(title,
            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle ?? '',
            style:
                const TextStyle(fontSize: 8, overflow: TextOverflow.ellipsis)),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(date ?? '',
                style:
                    const TextStyle(fontSize: 8, color: AppColors.activeColor)),
            Text(time ?? '',
                style:
                    const TextStyle(fontSize: 8, color: AppColors.activeColor))
          ],
        ),
      ),
    );
  }
}

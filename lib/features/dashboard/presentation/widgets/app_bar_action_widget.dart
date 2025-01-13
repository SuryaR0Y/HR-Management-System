import 'package:flutter/material.dart';
import 'package:badges/badges.dart' as badges;
import 'package:gap/gap.dart';
import 'package:hrmware/core/theme/app_colors.dart';
import 'package:hrmware/core/widget/custom_button.dart';
import 'package:hrmware/features/dashboard/presentation/widgets/notification_item_widget.dart';

class AppBarActionWidget extends StatelessWidget {
  const AppBarActionWidget({super.key});

  Widget _showNotification(BuildContext context) {
    return Dialog(
      alignment: Alignment.topRight,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(5))),
      insetPadding: const EdgeInsets.only(right: 75, top: 55, left: 20),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ConstrainedBox(
              constraints: BoxConstraints(
                  maxHeight: MediaQuery.sizeOf(context).height * .45),
              child: ListView.separated(
                separatorBuilder: (context, index) => const Gap(2),
                itemCount: 5,
                itemBuilder: (context, index) {
                  return const NotificationItemWidget(
                    icon: Icons.newspaper,
                    title: 'News Updated',
                    subtitle:
                        'Locker facility is now available at office space to store your belongings during working hours',
                    date: '06-01-2025',
                    time: '12:03',
                  );
                },
              ),
            ),
            CustomButton(
              onPressed: () {},
              title: 'Check All Notification',
            ),
            CustomButton(
              color: AppColors.successColor,
              onPressed: () {},
              title: 'Mark All Read',
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        badges.Badge(
          onTap: () => showDialog(
            context: context,
            builder: (context) => _showNotification(context),
          ),
          badgeStyle: const badges.BadgeStyle(
            badgeColor: AppColors.activeColor,
          ),
          badgeContent: const Text('10',
              style: TextStyle(color: AppColors.backgroundColor, fontSize: 8)),
          child: Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.secondaryBackgroundColor),
              child: const Icon(Icons.notifications, size: 18)),
        ),
        const Gap(20),
        const CircleAvatar(
          radius: 24,
          backgroundImage: NetworkImage(
              'https://i.pinimg.com/236x/ee/c3/d3/eec3d30786e3270e6fd562453f3e7a12.jpg'),
          backgroundColor: AppColors.activeColor,
        ),
        const Gap(10)
      ],
    );
  }
}

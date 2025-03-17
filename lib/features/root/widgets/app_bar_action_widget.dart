import 'package:flutter/material.dart';
import 'package:badges/badges.dart' as badges;
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/app_route.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_circular_avatar.dart';
import 'package:hrmware/widget/custom_list_tile.dart';

class AppBarActionWidget extends StatelessWidget {
  const AppBarActionWidget({super.key});

  Widget _showNotification(BuildContext context) {
    final TextStyle dateTimeStyle =
        TextStyle(fontSize: 8, color: context.colorScheme.secondary);

    return Dialog(
      alignment: Alignment.topRight,
      backgroundColor: context.colorScheme.primary,
      shape: const RoundedRectangleBorder(
          borderRadius:
              BorderRadius.all(Radius.circular(AppConstants.spacingSmall))),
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
                  return CustomListTile.withCard(
                    titleFontSize: 10,
                    subTitleFontSize: 9,
                    leading: const Icon(Icons.newspaper,color: Colors.black,),
                    title: 'News Updated',
                    subtitle:
                        'Locker facility is now available at office space to store your belongings during working hours',
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text('06-01-2025', style: dateTimeStyle),
                        Text('12:03 AM', style: dateTimeStyle)
                      ],
                    ),
                  );
                },
              ),
            ),
            const Gap(AppConstants.spacingSmall),
            CustomButton(
              width: double.infinity,
              color: context.colorScheme.secondary,
              onPressed: () {},
              title: 'Check All Notification',
            ),
            const Gap(AppConstants.spacingSmall),
            CustomButton(
              width: double.infinity,
              color: context.colorScheme.secondary,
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
      // mainAxisAlignment: MainAxisAlignment.start,
      children: [
        badges.Badge(
          onTap: null,
          badgeStyle: badges.BadgeStyle(
            badgeColor: context.colorScheme.secondary,
          ),
          badgeContent: Text('10',
              style: TextStyle(
                  color: context.colorScheme.surfaceContainerLowest,
                  fontSize: 9)),
          child: InkWell(
            onTap: () => showDialog(
              context: context,
              builder: (context) => _showNotification(context),
            ),
            child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: context.colorScheme.secondaryContainer),
                child: Icon(
                  Icons.notifications,
                  size: AppConstants.iconSizeSmall,
                  color: context.colorScheme.onSurfaceVariant,
                )),
          ),
        ),
        const Gap(20),
        InkWell(
          onTap: () => context.push(AppRoute.profileScreen),
          child: const CustomCircularAvatar(radius: 24),
        ),
        const Gap(10)
      ],
    );
  }
}

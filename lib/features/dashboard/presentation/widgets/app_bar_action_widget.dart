import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:badges/badges.dart' as badges;
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/image_path.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_list_tile.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppBarActionWidget extends StatelessWidget {
  const AppBarActionWidget({super.key});

  Widget _showNotification(BuildContext context) {
    final TextStyle dateTimeStyle =
        TextStyle(fontSize: 8, color: context.colorScheme.primaryFixed);

    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 1.5, sigmaY: 1.5),
      child: Dialog(
        alignment: Alignment.topRight,
        backgroundColor: context.colorScheme.primary,
        shape: const RoundedRectangleBorder(
            borderRadius:
                BorderRadius.all(Radius.circular(AppConstants.spacing10))),
        insetPadding: const EdgeInsets.only(right: 50, top: 50, left: 15),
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
                      titleFontSize: 11,
                      subTitleFontSize: 9,
                      subTitleColor: context.colorScheme.secondary,
                      leading: Icon(
                        Icons.newspaper,
                        size: AppConstants.size30,
                        color: context.colorScheme.primaryFixed,
                      ),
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
              const Gap(AppConstants.spacing10),
              CustomButton(
                color: context.colorScheme.secondary,
                onPressed: () {},
                title: 'Check All Notification',
                titleSize: AppConstants.fontSize12,
              ),
              const Gap(AppConstants.spacing10),
              CustomButton(
                color: context.colorScheme.primaryFixed,
                onPressed: () {},
                title: 'Mark All Read',
                titleSize: AppConstants.fontSize12,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
          left: AppConstants.spacing40, right: AppConstants.spacing15),
      child: badges.Badge(
        onTap: null,
        badgeStyle: badges.BadgeStyle(
          badgeColor: context.colorScheme.primaryFixed,
        ),
        badgeContent: Text(
          '10',
          style: TextStyle(
            color: context.colorScheme.onPrimary,
            fontSize: AppConstants.fontSize9,
          ),
        ),
        child: InkWell(
          onTap: () => showDialog(
            context: context,
            builder: (context) => _showNotification(context),
          ),
          child: SvgPicture.asset(ImagePath.notificationImg,
              width: AppConstants.size24, height: AppConstants.size24),
        ),
      ),
    );
  }
}

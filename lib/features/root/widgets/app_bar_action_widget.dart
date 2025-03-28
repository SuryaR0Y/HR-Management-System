import 'package:flutter/material.dart';
import 'package:badges/badges.dart' as badges;
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_list_tile.dart';
import 'package:flutter_svg/flutter_svg.dart';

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
              BorderRadius.all(Radius.circular(AppConstants.spacing10))),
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
                    leading: const Icon(
                      Icons.newspaper,
                      color: ColorPalette.appBlack,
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
              width: double.infinity,
              color: context.colorScheme.secondary,
              radius: AppConstants.radius10,
              onPressed: () {},
              title: 'Check All Notification',
            ),
            const Gap(AppConstants.spacing10),
            CustomButton(
              width: double.infinity,
              color: context.colorScheme.secondary,
              radius: AppConstants.radius10,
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
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.only(
                left: AppConstants.spacing40, right: AppConstants.spacing15),
            child: badges.Badge(
              onTap: null,
              badgeStyle: const badges.BadgeStyle(
                badgeColor: ColorPalette.appBlack,
              ),
              badgeContent: const Text(
                '10',
                style: TextStyle(
                  color: ColorPalette.appWhite,
                  fontSize: 9,
                ),
              ),
              child: InkWell(
                onTap: () => showDialog(
                  context: context,
                  builder: (context) => _showNotification(context),
                ),
                child: SvgPicture.asset(
                  'assets/images/notification.svg',
                  width: AppConstants.size24,
                  height: AppConstants.size24,
                  color: context.colorScheme.secondary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/model/menu_icon.dart';
import 'package:hrmware/widget/icon_container.dart';

class ListConstants {
  static final List<IconData> bottomNavigationBarMenu = [
    Icons.home_outlined,
    Icons.currency_rupee_outlined,
    Icons.query_builder,
    Icons.calendar_month_outlined,
  ];

  static final List<MenuIcon> mainMenu = [
    MenuIcon(
        title: "Organization",
        icon: const Image(
          image: AssetImage('assets/images/organization.png'),
          height: AppConstants.size24,
          color: ColorPalette.primary,
        )),
    MenuIcon(
        title: "News & Tips",
        icon: const Image(
          image: AssetImage('assets/images/news-tips.png'),
          height: AppConstants.size24,
          color: ColorPalette.primary,
        )),
    MenuIcon(
      title: "My Expense",
      icon: const Image(
        image: AssetImage('assets/images/reimbursement.png'),
        height: AppConstants.size24,
        color: ColorPalette.primary,
      ),
    ),
    MenuIcon(
      title: "Advance Salary",
      icon: const Image(
        image: AssetImage('assets/images/payday-advance.png'),
        height: AppConstants.size24,
        color: ColorPalette.primary,
      ),
    ),
  ];

  static List<Map<String, dynamic>> get profileOptions {
    return [
      {
        'index': 0,
        'title': "Get Free HR Expert Support",
        'icon': const IconContainer(
          icon: Icon(
            Icons.help_outline,
            size: 20,
            color: ColorPalette.primary,
          ),
        )
      },
      {
        'index': 1,
        'title': "Change Password",
        'icon': IconContainer(
            icon: Image.asset(
          'assets/images/rotation-lock.png',
          color: ColorPalette.primary,
          height: 20,
        ))
      },
      {
        'index': 2,
        'title': "Logout",
        'icon': const IconContainer(
          icon: Icon(
            Icons.logout,
            size: 20,
            color: ColorPalette.primary,
          ),
        )
      },
    ];
  }

  static List<Map<String, dynamic>> status = [
    {'id': 0, 'type': 'Started Working'},
    {'id': 1, 'type': 'In Progress'},
    {'id': 2, 'type': 'Completed'},
  ];

  static List<Map<String, dynamic>> leavesType = [
    {'id': 0, 'type': 'Sick Leave'},
    {'id': 1, 'type': 'Casual Leave'},
  ];

  static List<Map<String, dynamic>> yesOrNo = [
    {'id': 1, 'type': 'Yes'},
    {'id': 0, 'type': 'No'},
  ];
}

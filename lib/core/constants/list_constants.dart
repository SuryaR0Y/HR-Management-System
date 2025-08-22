import 'package:flutter/material.dart';
import 'package:hrmware/core/model/menu_icon.dart';

class ListConstants {
  static final List<IconData> bottomNavigationBarMenu = [
    Icons.dashboard,
    Icons.business,
    Icons.calendar_month,
    Icons.perm_contact_calendar,
  ];

  static final List<MenuIcon> mainMenu = [
    MenuIcon(title: "Salary", icon: Icons.currency_rupee_outlined),
    MenuIcon(title: "News & Tips", icon: Icons.newspaper),
  ];

  static List<Map<String, dynamic>> get profileOptions {
    return [
      {
        'index': 0,
        'title': "Get Free HR Expert Support",
        'icon': Image.asset(
          'assets/images/support.png',
          height: 30,
        ),
      },
      {
        'index': 1,
        'title': "Change Password",
        'icon': Image.asset(
          'assets/images/rotation-lock.png',
          height: 30,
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
    {'id': 0, 'type': 'Yes'},
    {'id': 1, 'type': 'No'},
  ];
}

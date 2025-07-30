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
    MenuIcon(title: "Employee", icon: Icons.person),
    MenuIcon(title: "Salary", icon: Icons.currency_rupee_outlined),
    MenuIcon(title: "News & Tips", icon: Icons.newspaper),
    MenuIcon(title: "Contact", icon: Icons.call),
  ];

  static final profileOptions = [
    "Information",
    "Education",
    "Experience",
    "Bank",
    "Documents",
    "Help",
    "Change Password",
  ];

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

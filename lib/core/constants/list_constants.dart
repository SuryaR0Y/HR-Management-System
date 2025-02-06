import 'package:flutter/material.dart';
import 'package:hrmware/core/model/menu_icon.dart';

class ListConstants {
  static final List<MenuIcon> bottomNavigationBarMenu = [
    MenuIcon(title: "Dashboard", icon: Icons.dashboard),
    MenuIcon(title: "Organization", icon: Icons.business),
    MenuIcon(title: "Attendance", icon: Icons.calendar_month),
    MenuIcon(title: "Salary", icon: Icons.currency_rupee_outlined),
  ];

  static final List<MenuIcon> mainMenu = [
    MenuIcon(title: "Config", icon: Icons.settings),
    MenuIcon(title: "Employee", icon: Icons.person),
    MenuIcon(title: "Leaves", icon: Icons.calendar_today_sharp),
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
}

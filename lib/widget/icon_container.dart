import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/color_palette.dart';

class IconContainer extends StatelessWidget {
  const IconContainer({super.key, required this.icon, this.radius = 20, this.containerColor = ColorPalette.iconContainer});

  final Widget icon;
  final double radius;
  final Color containerColor;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      backgroundColor: containerColor,
      radius: radius,
      child: icon,
    );
  }
}

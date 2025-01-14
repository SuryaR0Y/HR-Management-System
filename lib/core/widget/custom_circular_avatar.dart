import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/extensions.dart';

class CustomCircularAvatar extends StatelessWidget {
  const CustomCircularAvatar({super.key, required this.radius});
  final double radius;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundImage: const NetworkImage(
          'https://i.pinimg.com/236x/ee/c3/d3/eec3d30786e3270e6fd562453f3e7a12.jpg'),
      backgroundColor: context.colorScheme.primary,
    );
  }
}

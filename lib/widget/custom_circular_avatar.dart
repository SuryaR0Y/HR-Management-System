import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';

class CustomCircularAvatar extends StatelessWidget {
  const CustomCircularAvatar({super.key, this.radius = AppConstants.radius10});
  final double radius;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final double avatarWidth = screenWidth * 0.10;
    final double avatarHeight = avatarWidth;

    return Container(
      width: avatarWidth,
      height: avatarHeight,
      decoration: BoxDecoration(
        color: context.colorScheme.onPrimary,
        borderRadius: BorderRadius.circular(8.0),
        image: const DecorationImage(
          image: NetworkImage(
            'https://i.pinimg.com/236x/ee/c3/d3/eec3d30786e3270e6fd562453f3e7a12.jpg',
          ),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

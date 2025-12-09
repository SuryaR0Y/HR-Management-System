import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/widget/circular_text.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class CustomCircularAvatar extends StatelessWidget {
  const CustomCircularAvatar({
    super.key,
    required this.url,
    required this.name,
    this.size = 50,
    this.backGroundColor = ColorPalette.primary,
    this.textColor = ColorPalette.secondary,
  });

  final String url;
  final String name;
  final double? size;
  final Color backGroundColor;
  final Color textColor;

  bool get isNetworkImage {
    return url.startsWith('http://') || url.startsWith('https://');
  }

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: size,
      backgroundColor: backGroundColor,
      child: ClipOval(
        child: isNetworkImage
            ? CachedNetworkImage(
                imageUrl: url,
                fit: BoxFit.cover,
                placeholder: (context, url) => LoadingAnimationWidget.beat(color: ColorPalette.iconContainer, size: AppConstants.size10),
                errorWidget: (context, url, error) => CircularText(text: name[0], textColor: textColor),
              )
            : (url.isNotEmpty ? Image.file(File(url), fit: BoxFit.cover) : CircularText(text: name[0], textColor: textColor)),
      ),
    );
  }
}

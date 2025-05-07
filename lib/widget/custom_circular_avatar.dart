import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/widget/circular_text.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class CustomCircularAvatar extends StatelessWidget {
  const CustomCircularAvatar({
    super.key,
    required this.url,
    required this.name,
    this.size,
  });

  final String url;
  final String name;
  final double? size;

  @override
  Widget build(BuildContext context) {
    final double avatarSize = size ?? MediaQuery.of(context).size.width * 0.10;

    return CachedNetworkImage(
      imageUrl: url,
      imageBuilder: (context, imageProvider) => Container(
        width: avatarSize,
        height: avatarSize,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          image: DecorationImage(
            image: imageProvider,
            fit: BoxFit.cover,
          ),
        ),
      ),
      placeholder: (context, url) => LoadingAnimationWidget.beat(
        color: context.colorScheme.primaryFixed,
        size: AppConstants.size10,
      ),
      errorWidget: (context, url, error) => CircularText(text: name[0]),
    );
  }
}

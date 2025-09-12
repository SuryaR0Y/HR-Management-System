import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/widget/circular_text.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class CustomCircularAvatar extends StatelessWidget {
  const CustomCircularAvatar({
    super.key,
    required this.url,
    required this.name,
    this.size = 50,
  });

  final String url;
  final String name;
  final double? size;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: size,
      backgroundColor: context.colorScheme.primary,
      child: CachedNetworkImage(
        imageUrl: url,
        imageBuilder: (context, imageProvider) {
          return Image(image: imageProvider);
        },
        // (context, imageProvider)
        //  => CircleAvatar(
        //   width: avatarSize,
        //   height: avatarSize,
        //   decoration: BoxDecoration(
        //     shape: BoxShape.circle,
        //     image: DecorationImage(
        //       image: imageProvider,
        //       fit: BoxFit.cover,
        //     ),
        //   ),
        //   radius: avatarSize,
        //   child: Image(image: imageProvider),
        // ),
        placeholder: (context, url) => LoadingAnimationWidget.beat(
          color: ColorPalette.iconContainer,
          size: AppConstants.size10,
        ),
        errorWidget: (context, url, error) => CircularText(text: name[0]),
      ),
    );
  }
}

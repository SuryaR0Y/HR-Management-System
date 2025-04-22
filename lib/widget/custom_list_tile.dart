import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';

class CustomListTile extends StatelessWidget {
  const CustomListTile.withCard(
      {super.key,
      required this.leading,
      required this.title,
      this.subtitle = '',
      this.trailing,
      this.titleFontSize,
      this.titleFontWeight = FontWeight.bold,
      this.subTitleFontSize,
      this.useCard = true,
      this.background,
      this.titleColor,
      this.subTitleColor});

  const CustomListTile(
      {super.key,
      required this.leading,
      required this.title,
      this.subtitle = '',
      this.trailing,
      this.titleFontSize,
      this.titleFontWeight = FontWeight.bold,
      this.subTitleFontSize,
      this.useCard = false,
      this.background,
      this.titleColor,
      this.subTitleColor});

  final Widget leading;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final double? titleFontSize;
  final double? subTitleFontSize;
  final FontWeight? titleFontWeight;
  final bool useCard;
  final Color? background;
  final Color? titleColor;
  final Color? subTitleColor;

  Widget _buildListTitle() {
    return Builder(builder: (context) {
      return Container(
        decoration: BoxDecoration(
            color: background ?? context.colorScheme.surface,
            borderRadius: BorderRadius.circular(AppConstants.spacing10)),
        child: ListTile(
          leading: leading,
          title: Padding(
            padding: const EdgeInsets.only(bottom: AppConstants.spacing3),
            child: Text(
              title,
              maxLines: 1,
              style: context.textTheme.bodyMedium!.copyWith(
                  fontSize: titleFontSize,
                  fontWeight: titleFontWeight,
                  overflow: TextOverflow.ellipsis,
                  color: titleColor ?? context.colorScheme.primary),
            ),
          ),
          contentPadding: const EdgeInsets.only(
              right: AppConstants.spacing5, left: AppConstants.spacing5),
          subtitle: Text(
            subtitle,
            maxLines: 1,
            style: context.textTheme.bodySmall!.copyWith(
                fontSize: subTitleFontSize,
                overflow: TextOverflow.ellipsis,
                color: subTitleColor ?? context.colorScheme.primary),
          ),
          trailing: trailing,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    if (useCard) {
      return Card(
        shape: const RoundedRectangleBorder(
            borderRadius:
                BorderRadius.all(Radius.circular(AppConstants.spacing10))),
        color: background,
        child: _buildListTitle(),
      );
    } else {
      return _buildListTitle();
    }
  }
}

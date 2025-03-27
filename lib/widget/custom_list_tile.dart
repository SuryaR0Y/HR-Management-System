import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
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
      this.background});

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
      this.background});

  final Widget leading;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final double? titleFontSize;
  final double? subTitleFontSize;
  final FontWeight? titleFontWeight;
  final bool useCard;
  final Color? background;

  Widget _buildListTitle() {
    return Builder(builder: (context) {
      return Container(
        decoration: BoxDecoration(
            color: context.colorScheme.primary,
            borderRadius: BorderRadius.circular(AppConstants.spacing10)),
        child: ListTile(
          leading: leading,
          //  minLeadingWidth: 50,
          title: Text(
            title,
            maxLines: 2,
            style: context.textTheme.bodyMedium!.copyWith(
                fontSize: titleFontSize,
                fontWeight: titleFontWeight,
                overflow: TextOverflow.ellipsis,
                color: ColorPalette.appBlack),
          ),
          contentPadding: EdgeInsets.only(right: 6, left: 8),
          subtitle: Text(
            subtitle,
            style: context.textTheme.bodySmall!.copyWith(
                fontSize: subTitleFontSize,
                overflow: TextOverflow.ellipsis,
                color: ColorPalette.appBlack),
          ),
          trailing: trailing,
          // shape: RoundedRectangleBorder(
          //     side: BorderSide(color: context.colorScheme.secondary),
          //     borderRadius: BorderRadius.circular(AppConstants.spacing10)
          //     ),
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

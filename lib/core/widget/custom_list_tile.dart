import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/extensions.dart';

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
      this.useCard = true});

  const CustomListTile(
      {super.key,
      required this.leading,
      required this.title,
      this.subtitle = '',
      this.trailing,
      this.titleFontSize,
      this.titleFontWeight = FontWeight.bold,
      this.subTitleFontSize,
      this.useCard = false});

  final Widget leading;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final double? titleFontSize;
  final double? subTitleFontSize;
  final FontWeight? titleFontWeight;
  final bool useCard;

  Widget _buildListTitle() {
    return Builder(builder: (context) {
      return ListTile(
        leading: leading,
        title: Text(
          title,
          maxLines: 2,
          style: context.textTheme.bodyMedium!.copyWith(
              fontSize: titleFontSize,
              fontWeight: titleFontWeight,
              overflow: TextOverflow.ellipsis),
        ),
        subtitle: Text(
          subtitle,
          style: context.textTheme.bodySmall!.copyWith(
              fontSize: subTitleFontSize, overflow: TextOverflow.ellipsis),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    if (useCard) {
      return Card(
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(5))),
        color: context.colorScheme.primaryContainer,
        child: _buildListTitle(),
      );
    } else {
      return _buildListTitle();
    }
  }
}

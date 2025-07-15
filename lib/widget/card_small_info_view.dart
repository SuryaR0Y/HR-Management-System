import 'package:flutter/material.dart';
import 'package:hrmware/core/utils/extensions.dart';

class CardSmallInfoView extends StatelessWidget {
  const CardSmallInfoView({
    super.key,
    this.heading,
    this.desc,
    this.showDivider = true,
  });
  final String? heading;
  final String? desc;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final TextStyle headingTextStyle = context.textTheme.labelSmall!.copyWith(color: context.colorScheme.surface);
    final TextStyle descTextStyle = context.textTheme.labelSmall!.copyWith(color: context.colorScheme.surface);

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(heading ?? 'N/A', style: headingTextStyle),
            Text(desc ?? 'N/A', style: descTextStyle),
          ],
        ),
        showDivider
            ? Divider(
                thickness: 1,
                color: context.colorScheme.surfaceContainerLowest,
              )
            : Container()
      ],
    );
  }
}

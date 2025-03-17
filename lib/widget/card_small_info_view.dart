import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:hrmware/core/utils/extensions.dart';

class CardSmallInfoView extends StatelessWidget {
  const CardSmallInfoView(
      {super.key, this.heading, this.desc, this.showDivider = true, });
  final String? heading;
  final String? desc;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final TextStyle textStyle = context.textTheme.labelSmall!
        .copyWith(color: context.colorScheme.secondary);
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(heading ?? 'N/A',
                style: context.textTheme.labelSmall!
                    .copyWith(color: context.colorScheme.secondary)),
            Text(desc ?? 'N/A', style: textStyle),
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

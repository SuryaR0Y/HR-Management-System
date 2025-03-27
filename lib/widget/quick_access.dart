import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/color_palette.dart';

class QuickAccess extends StatelessWidget {
  const QuickAccess({
    super.key,
    required this.title,
  });
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(color: ColorPalette.appBlack),
            ),
            const Icon(Icons.arrow_right_alt_rounded),
          ],
        ),
        const Divider(),
      ],
    );
  }
}

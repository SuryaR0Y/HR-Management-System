import 'package:flutter/material.dart';
import 'package:hrmware/core/theme/color_palette.dart';
import 'package:hrmware/core/widget/custom_card.dart';

class BottomSheetWidget extends StatelessWidget {
  const BottomSheetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      height: MediaQuery.sizeOf(context).height * .50,
      color: ColorPalette.secondaryBackgroundColor,
      child: const Wrap(
        spacing: 20,
        children: [
          CustomCard(),
          CustomCard(),
        ],
      ),
    );
  }
}

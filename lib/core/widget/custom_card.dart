import 'package:flutter/material.dart';
import 'package:hrmware/core/theme/color_palette.dart';

class CustomCard extends StatelessWidget {
  const CustomCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
          color: ColorPalette.backgroundColor,
          boxShadow: [
            BoxShadow(color: ColorPalette.backgroundColor, offset: Offset(1, 1))
          ],
          borderRadius: BorderRadius.all(Radius.circular(10))),
      padding: const EdgeInsets.all(20),
      child: const Column(
        children: [
          Icon(Icons.newspaper),
          Text('News & Tips'),
        ],
      ),
    );
  }
}

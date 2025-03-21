import 'package:flutter/material.dart';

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
            Text(title,style: const TextStyle(color: Colors.black),),
            
            const Icon(Icons.arrow_right_alt_rounded),
          ],
        ),
        const Divider(),
      ],
    );
  }
}

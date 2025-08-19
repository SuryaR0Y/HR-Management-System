import 'package:flutter/material.dart';

class TipsList extends StatefulWidget {
  const TipsList({super.key});

  @override
  State<TipsList> createState() => _TipsListState();
}

class _TipsListState extends State<TipsList> {
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Tips'));
  }
}

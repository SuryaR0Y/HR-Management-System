import 'package:flutter/material.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({super.key, this.textController});

  final TextEditingController? textController;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: textController,
    );
  }
}

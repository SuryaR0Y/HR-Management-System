import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/menu_icons.dart';
import 'package:hrmware/core/model/menu_icon.dart';
import 'package:hrmware/core/widget/custom_card.dart';

class BottomSheetWidget extends StatelessWidget {
  const BottomSheetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.sizeOf(context).height * .50,
      child: GridView.builder(
        padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 15),
        shrinkWrap: true,
        itemCount: MenuIcons.mainMenu.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3, crossAxisSpacing: 10, mainAxisSpacing: 10),
        itemBuilder: (context, index) {
          final MenuIcon item = MenuIcons.mainMenu[index];
          return CustomCard(title: item.title, icons: item.icon);
        },
      ),
    );
  }
}

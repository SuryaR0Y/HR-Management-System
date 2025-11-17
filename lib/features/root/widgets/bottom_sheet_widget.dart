import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/config/routes/app_route.dart';
import 'package:hrmware/core/constants/list_constants.dart';
import 'package:hrmware/core/model/menu_icon.dart';
import 'package:hrmware/widget/custom_card.dart';

class BottomSheetWidget extends StatelessWidget {
  const BottomSheetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.45,
      child: GridView.builder(
        padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 15),
        shrinkWrap: true,
        itemCount: ListConstants.mainMenu.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 10, mainAxisSpacing: 10),
        itemBuilder: (context, index) {
          final MenuIcon item = ListConstants.mainMenu[index];
          return InkWell(
            onTap: () {
              if (index == 0) {
                GoRouter.of(context).push(AppRoute.organization);
              } else if (index == 1) {
                GoRouter.of(context).push(AppRoute.newsAndTips);
              } else if (index == 2) {
                GoRouter.of(context).push(AppRoute.expense);
              } else if (index == 3) {
                GoRouter.of(context).push(AppRoute.advance);
              }
            },
            child: CustomCard(title: item.title, icons: item.icon),
          );
        },
      ),
    );
  }
}

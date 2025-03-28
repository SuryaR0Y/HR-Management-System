import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/constants/dummy.dart';
import 'package:hrmware/core/routes/app_route.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/widget/container_title.dart';
import 'package:hrmware/widget/custom_circular_avatar.dart';
import 'package:hrmware/widget/custom_list_tile.dart';
import 'package:hrmware/widget/date_box_widget.dart';
import 'package:hrmware/features/root/widgets/app_bar_action_widget.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        titleSpacing: 0,
        leading: Container(
          padding: EdgeInsets.all(10),
          child: InkWell(
            onTap: () => context.push(AppRoute.profileScreen),
            child: const CustomCircularAvatar(
              radius: 30,
            ),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hey, Suva',
              style: TextStyle(
                color: ColorPalette.appBlack,
                fontSize: 12,
                fontWeight: FontWeight.bold,
                fontFamily: "Poppins",
              ),
            ),
            Text(
              'Welcome back',
              style: TextStyle(
                color: ColorPalette.appBlack,
                fontSize: 8,
                fontFamily: "Poppins",
              ),
            ),
          ],
        ),
        actions: const [
          // AppBarActionWidget(),
        ],
        titleTextStyle:
            const TextStyle(fontSize: 20, color: ColorPalette.appBlack),
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
                vertical: AppConstants.spacing10,
                horizontal: AppConstants.spacing15),
            child: Column(
              children: [
                ContainerTitle(
                  iconName: Icons.newspaper,
                  title: 'Organization News',
                  actionWidget: Text('Read All',
                      style: context.textTheme.bodySmall!
                          .copyWith(color: context.colorScheme.secondary)),
                  child: ListView.builder(
                    itemCount: 5,
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, index) => CustomListTile(
                      leading: const DateBoxWidget(
                        month: 'JAN',
                        date: '01',
                        color: ColorPalette.appBlack,
                      ),
                      title: Dummy.organizationNews['title'] ?? '',
                      subtitle: Dummy.organizationNews['subtitle'] ?? '',
                    ),
                  ),
                ),
                const Gap(AppConstants.spacing30),
                ContainerTitle(
                  iconName: Icons.speaker_notes_outlined,
                  actionWidget: Text('Read All',
                      style: context.textTheme.bodySmall!
                          .copyWith(color: context.colorScheme.secondary)),
                  title: 'Tips for you',
                  child: ListView.builder(
                    itemCount: 5,
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, index) => CustomListTile(
                      leading: const DateBoxWidget(
                        //color: Colors.amber,
                        month: 'JAN',
                        date: '01',
                      ),
                      title: Dummy.tipsForYou['title'] ?? '',
                      subtitle: Dummy.tipsForYou['subtitle'] ?? '',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

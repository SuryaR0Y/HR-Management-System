import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/dummy.dart';
import 'package:hrmware/core/widget/container_title.dart';
import 'package:hrmware/core/widget/custom_list_tile.dart';
import 'package:hrmware/core/widget/date_box_widget.dart';
import 'package:hrmware/features/root/widgets/app_bar_action_widget.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
        actions: const [
          AppBarActionWidget(),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ContainerTitle(
              iconName: Icons.newspaper,
              title: 'Organization News',
              child: ListView.builder(
                itemCount: 5,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) => CustomListTile(
                  titleFontSize: 13,
                  subTitleFontSize: 11,
                  leading: const DateBoxWidget(),
                  title: Dummy.organizationNews['title'] ?? '',
                  subtitle: Dummy.organizationNews['subtitle'] ?? '',
                ),
              ),
            ),
            const Gap(20),
            ContainerTitle(
              iconName: Icons.speaker_notes_outlined,
              title: 'Tips for you',
              child: ListView.builder(
                itemCount: 5,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) => CustomListTile(
                  titleFontSize: 13,
                  subTitleFontSize: 11,
                  leading: const DateBoxWidget(),
                  title: Dummy.tipsForYou['title'] ?? '',
                  subtitle: Dummy.tipsForYou['subtitle'] ?? '',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

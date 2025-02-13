import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/dummy.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/widget/container_title.dart';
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
        actions: const [
          AppBarActionWidget(),
        ],
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
                vertical: AppConstants.spacingSmall,
                horizontal: AppConstants.spacingMedium),
            child: Column(
              children: [
                ContainerTitle(
                  iconName: Icons.newspaper,
                  title: 'Organization News',
                  actionWidget:
                      Text('Read All', style: context.textTheme.bodySmall),
                  child: ListView.builder(
                    itemCount: 5,
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, index) => CustomListTile(
                      leading: const DateBoxWidget(
                        month: 'JAN',
                        date: '01',
                      ),
                      title: Dummy.organizationNews['title'] ?? '',
                      subtitle: Dummy.organizationNews['subtitle'] ?? '',
                    ),
                  ),
                ),
                const Gap(AppConstants.spacingLarge),
                ContainerTitle(
                  iconName: Icons.speaker_notes_outlined,
                  actionWidget:
                      Text('Read All', style: context.textTheme.bodySmall),
                  title: 'Tips for you',
                  child: ListView.builder(
                    itemCount: 5,
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, index) => CustomListTile(
                      leading: const DateBoxWidget(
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

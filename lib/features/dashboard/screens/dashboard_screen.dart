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
        // title: const Column(
        //   crossAxisAlignment: CrossAxisAlignment.center,
          
        //   children: [
        //     Text('Suva Giri',style: TextStyle(color:Colors.black),),
        //     Text('welcome back',style: TextStyle(color: Colors.black),)
        //   ],
        // ),
        titleTextStyle: const TextStyle(fontSize: 20,color: Colors.black),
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
                      Text('Read All', style: context.textTheme.bodySmall!.copyWith(
                        color: context.colorScheme.secondary
                      )),
                  child: ListView.builder(
                    itemCount: 5,
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, index) => CustomListTile(
                      leading: const DateBoxWidget(
                        month: 'JAN',
                        date: '01',
                        color: Colors.black,
                      ),
                      title: Dummy.organizationNews['title'] ?? '',
                      
                      
                      subtitle: Dummy.organizationNews['subtitle'] ?? '',
                      
                    ),
                  ),
                ),
                const Gap(AppConstants.spacingHuge),
                ContainerTitle(
                  iconName: Icons.speaker_notes_outlined,
                  actionWidget:
                      Text('Read All',style: context.textTheme.bodySmall!.copyWith(
                        color: context.colorScheme.secondary
                      )),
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

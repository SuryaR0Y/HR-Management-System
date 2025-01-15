import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/extensions.dart';
import 'package:hrmware/core/widget/custom_list_tile.dart';
import 'package:hrmware/features/dashboard/presentation/widgets/date_box_widget.dart';
import 'package:hrmware/features/root/presentation/widgets/app_bar_action_widget.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: const [
          AppBarActionWidget(),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 15),
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: context.colorScheme.primaryContainer,
                borderRadius: const BorderRadius.all(
                  Radius.circular(8),
                ),
              ),
              child: Column(children: [
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.newspaper,
                            size: 20,
                          ),
                          Gap(5),
                          Text(
                            'Organization News',
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          )
                        ],
                      ),
                      Text('Read All', style: TextStyle(fontSize: 12))
                    ],
                  ),
                ),
                const Divider(),
                ListView.builder(
                  itemCount: 5,
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder: (context, index) => const CustomListTile(
                    titleFontSize: 13,
                    subTitleFontSize: 11,
                    leading: DateBoxWidget(),
                    title:
                        'Locker facility is now available at office space to store your belongings during working hours',
                    subtitle:
                        'Hello,We have arranged lockers at office premise where you can keep your bags and related belongings',
                  ),
                ),
              ]),
            ),
            const Gap(20),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 15),
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: context.colorScheme.primaryContainer,
                borderRadius: const BorderRadius.all(
                  Radius.circular(8),
                ),
              ),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.speaker_notes_outlined,
                            size: 20,
                          ),
                          Gap(5),
                          Text(
                            'Tips for you',
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          )
                        ],
                      ),
                      Text('Read All', style: TextStyle(fontSize: 12))
                    ],
                  ),
                ),
                const Divider(),
                ListView.builder(
                  itemCount: 5,
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder: (context, index) => const CustomListTile(
                    titleFontSize: 13,
                    subTitleFontSize: 11,
                    leading: DateBoxWidget(),
                    title:
                        'WHO - Coronavirus disease (COVID-19) advice for the public',
                    subtitle:
                        'Stay aware of the latest information on the COVID-19 outbreak',
                  ),
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}

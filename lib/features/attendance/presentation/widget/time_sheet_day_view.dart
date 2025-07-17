import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/dummy.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/widget/animated_tab_bar.dart';
import 'package:hrmware/widget/card_small_info_view.dart';
import 'package:hrmware/widget/data_card.dart';

class TimeSheetDayView extends StatefulWidget {
  const TimeSheetDayView({super.key, required this.selectedDay});

  final DateTime selectedDay;

  @override
  State<TimeSheetDayView> createState() => _TimeSheetDayViewState();
}

class _TimeSheetDayViewState extends State<TimeSheetDayView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacing15),
      child: Expanded(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Gap(20),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(AppConstants.radius10), color: context.colorScheme.primary),
                child: const Column(
                  children: [
                    CardSmallInfoView(
                      heading: 'In Time',
                      desc: "10:01 AM",
                    ),
                    CardSmallInfoView(
                      heading: 'Out Time',
                      desc: "07:09 PM",
                    ),
                    CardSmallInfoView(
                      heading: 'Out Date',
                      desc: "26-02-2025",
                    ),
                    CardSmallInfoView(
                      heading: 'In Comment',
                      desc: "Key:13",
                    ),
                    CardSmallInfoView(
                      heading: 'Out Comment',
                      desc: "Sign Out : 7:55",
                    ),
                    CardSmallInfoView(
                      heading: 'Duration(Hours)',
                      desc: "9 H 1 mins",
                    ),
                    CardSmallInfoView(
                      heading: 'Over Time(Hours)',
                      desc: "0 H 1 mins",
                      showDivider: false,
                    ),
                  ],
                ),
              ),
              const Gap(20),
              Text('EOD', style: context.textTheme.titleMedium),
              const Gap(5),
              AnimatedTabBar(colors: Helper.generateTaskColor(Dummy.tasks, context.colorScheme.primary), children: [
                ...Dummy.tasks.map(
                  (item) => DataCard(
                    color: context.colorScheme.surfaceContainerLowest,
                    statusBadgeColor: Helper.statusBackgroundColor(item['taskStatus']),
                    cardTitle: item['projectTitle'],
                    description: item['projectDescription'],
                    statusBadge: item['taskStatus'],
                    titleColor: context.colorScheme.primary,
                    descColor: context.colorScheme.primary,
                    // data: [
                    //   KeyValue(key: "Assigned By", value: item['assignedBy']),
                    //   KeyValue(key: "Hours Taken", value: item['hoursTaken']),
                    // ],
                  ),
                )
              ]),
              const Gap(20),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/dummy.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/widget/custom_badges.dart';
import 'package:hrmware/widget/custom_list_tile.dart';
import 'package:hrmware/widget/date_box_widget.dart';

class HolidayList extends StatelessWidget {
  const HolidayList({super.key});

  @override
  Widget build(BuildContext context) {
    final list = Dummy.holidayList;
    return Container(
      padding: EdgeInsets.symmetric(
          vertical: AppConstants.spacingLarge,
          horizontal: AppConstants.spacingLarge),
      child: ListView.builder(
        itemCount: list.length,
        itemBuilder: (context, index) {
          final year = list.keys.toList()[index];
          final holidays = list[year]!;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding:
                    EdgeInsets.symmetric(vertical: AppConstants.spacingSmall),
                child: Text(
                  year,
                  style: context.textTheme.titleLarge!
                      .copyWith(color: context.colorScheme.primary),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: holidays.map((holiday) {
                  return Column(
                    children: [
                      CustomListTile(
                        leading: DateBoxWidget(
                            month: "${holiday['month']}",
                            date: "${holiday['date']}"),
                        title: "${holiday['type']}",
                        subtitle: "${holiday['day']}",
                        trailing: holiday['isPassed'] == true
                            ? CustomBadges(
                                title: 'Upcoming',
                                backGroundColor: context.colorScheme.primary,
                              )
                            : null,
                      ),
                      Gap(AppConstants.spacingSmall)
                    ],
                  );
                }).toList(),
              ),
            ],
          );
        },
      ),
    );
  }
}

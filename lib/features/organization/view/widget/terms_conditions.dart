import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/dummy.dart';
import 'package:hrmware/core/model/key_value.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/widget/data_card.dart';

class TermsConditions extends StatelessWidget {
  const TermsConditions({super.key});

  @override
  Widget build(BuildContext context) {
    final list = Dummy.termsAndConditionsData;
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: AppConstants.spacingSmall),
      itemCount: list.length,
      shrinkWrap: true,
      separatorBuilder: (context, index) => const Gap(10),
      itemBuilder: (context, index) {
        final item = list[index];
        return Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.spacingMedium),
          child: DataCard(
            cardTitle: item['title']!,
            description: item['description']!,
            statusBadge: item['statusBadge']!,
            action: Icon(Icons.download_for_offline_outlined,
                color: context.colorScheme.secondary),
            data: [
              KeyValue(key: "Updated On", value: item['updatedOn']),
              KeyValue(key: "Updated On", value: item['updatedOn']),
              KeyValue(key: "Departments", value: item['departments']),
            ],
          ),
        );
      },
    );
  }
}

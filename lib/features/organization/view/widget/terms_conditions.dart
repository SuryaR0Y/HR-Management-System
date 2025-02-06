import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/dummy.dart';
import 'package:hrmware/widget/data_card.dart';

class TermsConditions extends StatelessWidget {
  const TermsConditions({super.key});

  @override
  Widget build(BuildContext context) {
    final list = Dummy.termsAndConditionsData;
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 20),
      itemCount: list.length,
      shrinkWrap: true,
      separatorBuilder: (context, index) => const Gap(10),
      itemBuilder: (context, index) {
        final item = list[index];
        return DataCard(
            cardTitle: item['title']!,
            description: item['description']!,
            statusBadge: item['statusBadge']!,
            updatedOn: item['updatedOn']!,
            updatedBy: item['updatedBy']!,
            departments: item['departments']!);
      },
    );
  }
}

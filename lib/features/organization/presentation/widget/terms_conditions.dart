import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/dummy.dart';
import 'package:hrmware/core/model/key_value.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/organization/presentation/bloc/organization_bloc.dart';
import 'package:hrmware/widget/data_card.dart';

class TermsConditions extends StatefulWidget {
  const TermsConditions({super.key});

  @override
  State<TermsConditions> createState() => _TermsConditionsState();
}

class _TermsConditionsState extends State<TermsConditions> {
  @override
  void initState() {
    _onInitialCall();
    super.initState();
  }

  void _onInitialCall() {
    context.read<OrganizationBloc>().add(TermsAndConditionEvent(10, 1));
  }

  @override
  Widget build(BuildContext context) {
    final list = Dummy.termsAndConditionsData;
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: AppConstants.spacing10),
      itemCount: list.length,
      shrinkWrap: true,
      separatorBuilder: (context, index) => const Gap(10),
      itemBuilder: (context, index) {
        final item = list[index];
        return Padding(
          padding:
              const EdgeInsets.symmetric(horizontal: AppConstants.spacing15),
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

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/organization/domain/entities/policy.dart';
import 'package:hrmware/features/organization/presentation/bloc/organization_bloc.dart';
import 'package:hrmware/widget/data_card.dart';
import 'package:hrmware/widget/loader.dart';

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
    return BlocBuilder<OrganizationBloc, OrganizationState>(
        builder: (BuildContext context, state) {
      if (state is OrganizationLoading) {
        return const Loader();
      }
      if (state is OrganizationError) {
        return const Center(child: Text(StringConstants.noItem));
      }
      if (state is TermsAndConditionSuccess) {
        final List<Policy> policy = state.policy;

        return ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: AppConstants.spacing10),
          itemCount: policy.length,
          shrinkWrap: true,
          separatorBuilder: (context, index) =>
              const Gap(AppConstants.spacing10),
          itemBuilder: (context, index) {
            final item = policy[index];
            return Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.spacing15),
              child: DataCard(
                cardTitle: item.name,
                description: item.policyDescription!,
                statusBadge: item.status,
                extra: Helper.getFormattedDate(item.updatedAt ?? ''),
                action: Icon(Icons.download_for_offline_outlined,
                    color: context.colorScheme.onPrimary),
              ),
            );
          },
        );
      }
      return Container();
    });
  }
}

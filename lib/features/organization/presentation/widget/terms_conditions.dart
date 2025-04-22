import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/organization/domain/entities/policy.dart';
import 'package:hrmware/features/organization/presentation/bloc/organization_bloc.dart';
import 'package:hrmware/widget/data_card.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class TermsConditions extends StatefulWidget {
  const TermsConditions({super.key});

  @override
  State<TermsConditions> createState() => _TermsConditionsState();
}

class _TermsConditionsState extends State<TermsConditions> {
  late final OrganizationBloc _bloc;
  @override
  void initState() {
    _bloc = context.read<OrganizationBloc>();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrganizationBloc, OrganizationState>(
      bloc: _bloc,
      builder: (context, state) {
        return PagedListView<int, Policy>(
          state: state.policyState,
          fetchNextPage: _bloc.fetchNextPage,
          builderDelegate: PagedChildBuilderDelegate(
            invisibleItemsThreshold: 5,
            itemBuilder: (context, item, index) => Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.spacing15,
                  vertical: AppConstants.spacing5),
              child: DataCard(
                cardTitle: item.name,
                description: item.policyDescription!,
                statusBadge: item.status == 1
                    ? StringConstants.active
                    : StringConstants.inactive,
                extra: Helper.getFormattedDate(item.updatedAt ?? ''),
              ),
            ),
          ),
        );
      },
    );
  }
}

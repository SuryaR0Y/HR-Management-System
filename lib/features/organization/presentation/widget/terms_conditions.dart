import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/organization/domain/entities/policy.dart';
import 'package:hrmware/features/organization/presentation/blocs/terms_conditions/terms_conditions_bloc.dart';
import 'package:hrmware/widget/data_card.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class TermsConditions extends StatefulWidget {
  const TermsConditions({super.key});

  @override
  State<TermsConditions> createState() => _TermsConditionsState();
}

class _TermsConditionsState extends State<TermsConditions> {
  final PagingController<int, Policy> _pagingController = PagingController(firstPageKey: 1);
  late final TermsConditionsBloc _bloc;

  @override
  void initState() {
    _bloc = context.read<TermsConditionsBloc>();
    _pagingController.addPageRequestListener((pageKey) {
      _bloc.add(FetchTermsConditionsEvent(pageKey: pageKey));
    });
    super.initState();
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TermsConditionsBloc, TermsConditionsState>(
      bloc: _bloc,
      listener: (context, state) {
        if (state is TermsConditionsLoaded) {
          final isLastPage = state.isLastPage;
          if (isLastPage) {
            _pagingController.appendLastPage(state.items);
          } else {
            final nextPageKey = (_pagingController.nextPageKey ?? 1) + 1;
            _pagingController.appendPage(state.items, nextPageKey);
          }
        } else if (state is TermsConditionsError) {
          _pagingController.error = state.message;
        }
      },
      builder: (context, state) {
        return RefreshIndicator(
          onRefresh: () async {
            _pagingController.refresh();
          },
          child: PagedListView<int, Policy>(
            pagingController: _pagingController,
            builderDelegate: PagedChildBuilderDelegate(
              itemBuilder: (context, item, index) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacing15, vertical: AppConstants.spacing5),
                child: DataCard(
                  cardTitle: item.name ?? 'N/A',
                  color: context.colorScheme.onPrimary,
                  titleColor: context.colorScheme.primary,
                  borderColor: context.colorScheme.primary,
                  action: Text(
                    Helper.getFormattedDate(item.updatedAt ?? ''),
                    style: context.textTheme.labelSmall,
                  ),
                  description: Text(
                    item.policyDescription ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.labelSmall!.copyWith(overflow: TextOverflow.ellipsis, color: context.colorScheme.primary),
                  ),
                  statusBadge: item.status == 1 ? StringConstants.active : StringConstants.inactive,
                  extra: item.createdBy ?? 'N/A',
                  extraTextColor: context.colorScheme.primary,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

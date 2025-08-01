import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/leaves/domain/entities/leaves.dart';
import 'package:hrmware/features/leaves/presentation/blocs/leaves_bloc.dart';
import 'package:hrmware/features/leaves/presentation/widget/remaining_leaves_progress_bar.dart';
import 'package:hrmware/widget/data_card.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class LeavesHistory extends StatefulWidget {
  const LeavesHistory({super.key});

  @override
  State<LeavesHistory> createState() => _LeavesHistoryState();
}

class _LeavesHistoryState extends State<LeavesHistory> {
  final PagingController<int, Leaves> _pagingController = PagingController(firstPageKey: 1);
  late final LeavesBloc _leavesBloc;
  @override
  void initState() {
    _leavesBloc = context.read<LeavesBloc>();
    _pagingController.addPageRequestListener((pageKey) {
      _leavesBloc.add(FetchLeavesEvent(pageKey: pageKey));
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
    return BlocConsumer<LeavesBloc, LeavesState>(
        bloc: _leavesBloc,
        listener: (context, state) {
          if (state is LeavesLoaded) {
            final isLastPage = state.isLastPage;
            if (isLastPage) {
              _pagingController.appendLastPage(state.items);
            } else {
              final nextPageKey = (_pagingController.nextPageKey ?? 1) + 1;
              _pagingController.appendPage(state.items, nextPageKey);
            }
          } else if (state is LeavesError) {
            _pagingController.error = state.message;
          }
        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(AppConstants.spacing15),
            child: RefreshIndicator(
              onRefresh: () async {
                _pagingController.refresh();
              },
              child: Column(
                children: [
                  const Gap(AppConstants.spacing10),
                  Text(
                    'Remaining Leaves',
                    style: context.textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const Gap(AppConstants.spacing15),
                  const RemainingLeavesProgressBar(
                    totalSteps: 9,
                    currentStep: 2,
                    isRequired: false,
                    label: 'Sick Leave - (2/9)',
                  ),
                  const Gap(AppConstants.spacing15),
                  const RemainingLeavesProgressBar(
                    totalSteps: 9,
                    currentStep: 8,
                    isRequired: false,
                    label: 'Casual Leave - (8/9)',
                  ),
                  const Gap(AppConstants.spacing15),
                  Text(
                    'History',
                    style: context.textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const Gap(AppConstants.spacing15),
                  Expanded(
                    child: PagedListView<int, Leaves>(
                      pagingController: _pagingController,
                      builderDelegate: _buildDelegate(),
                    ),
                  ),
                  const Gap(AppConstants.spacing15),
                ],
              ),
            ),
          );
        });
  }
}

PagedChildBuilderDelegate<Leaves> _buildDelegate() {
  return PagedChildBuilderDelegate(
    newPageProgressIndicatorBuilder: (context) => LoadingAnimationWidget.beat(
      color: context.colorScheme.primaryFixed,
      size: AppConstants.size24,
    ),
    itemBuilder: (context, item, index) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppConstants.spacing5),
        child: DataCard(
          cardTitle: 'Start date - ${item.startDate}',
          description: item.reason ?? '',
          statusBadge: item.status == 1 ? 'Sick Leave' : 'Casual Leave',
        ),
      );
    },
  );
}

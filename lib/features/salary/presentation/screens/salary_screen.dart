import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/salary/domain/entities/salary_details.dart';
import 'package:hrmware/features/salary/presentation/bloc/salary_bloc.dart';
import 'package:hrmware/features/salary/presentation/screens/salary_details_screen.dart';
import 'package:hrmware/widget/data_card.dart';
import 'package:hrmware/widget/loader.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class SalaryScreen extends StatefulWidget {
  const SalaryScreen({super.key});

  @override
  State<SalaryScreen> createState() => _SalaryScreenState();
}

class _SalaryScreenState extends State<SalaryScreen> {
  final PagingController<int, SalaryDetails> _pagingController = PagingController(firstPageKey: 1);

  late final SalaryBloc _bloc;

  @override
  void initState() {
    _bloc = context.read<SalaryBloc>();

    _pagingController.addPageRequestListener((pageKey) {
      _bloc.add(FetchSalaryListEvent(pageKey: pageKey));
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
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          leading: InkWell(
              onTap: () {
                GoRouter.of(context).pop();
              },
              child: const Icon(Icons.arrow_back)),
          title: Text(
            'Salary History',
            style: context.textTheme.titleMedium!.copyWith(color: context.colorScheme.onPrimary),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Expanded(
                  child: BlocConsumer<SalaryBloc, SalaryState>(
                listener: (context, state) {
                  if (state is SalaryLoaded) {
                    final isLastPage = state.isLastPage;
                    if (isLastPage) {
                      _pagingController.appendLastPage(state.items);
                    } else {
                      final nextPageKey = (_pagingController.nextPageKey ?? 1) + 1;
                      _pagingController.appendPage(state.items, nextPageKey);
                    }
                  } else if (state is SalaryError) {
                    _pagingController.error = state.message;
                  }
                },
                builder: (context, state) => RefreshIndicator(
                  onRefresh: () async {
                    _pagingController.refresh();
                  },
                  child: PagedListView(
                      pagingController: _pagingController,
                      builderDelegate: PagedChildBuilderDelegate<SalaryDetails>(
                        firstPageProgressIndicatorBuilder: (context) => Loader(color: context.colorScheme.onPrimary),
                        newPageProgressIndicatorBuilder: (context) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: AppConstants.spacing5),
                          child: Loader(color: context.colorScheme.onPrimary),
                        ),
                        itemBuilder: (context, item, index) => Padding(
                          padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacing5, vertical: AppConstants.spacing5),
                          child: GestureDetector(
                            onTap: () {
                              Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) {
                                  return SalaryDetailsScreen(
                                    salaryDetailsId: item.salaryDetailsId ?? '',
                                    totalSalaryAmount: item.totalSalary ?? '',
                                  );
                                },
                              ));
                            },
                            child: DataCard(
                              cardTitle: item.name ?? 'N/A',
                              color: context.colorScheme.onPrimary,
                              titleColor: context.colorScheme.primary,
                              borderColor: context.colorScheme.primary,
                              action: Text(
                                '${item.salaryMonth} ${item.salaryYear}',
                                style: context.textTheme.labelSmall,
                              ),
                              description: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Net Pay - ${item.netSalary ?? ''}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style:
                                        context.textTheme.labelSmall!.copyWith(overflow: TextOverflow.ellipsis, color: context.colorScheme.primary),
                                  ),
                                  Text(
                                    'CTC - ${item.ctc ?? ''}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style:
                                        context.textTheme.labelSmall!.copyWith(overflow: TextOverflow.ellipsis, color: context.colorScheme.primary),
                                  ),
                                ],
                              ),
                              statusBadge: 'Payable - ${item.daysPayable ?? ''}',
                              extra: 'Leaves - ${item.totalLeaves.toString()}',
                              extraTextColor: context.colorScheme.primary,
                            ),
                          ),
                        ),
                      )),
                ),
              )),
            ],
          ),
        ));
  }
}

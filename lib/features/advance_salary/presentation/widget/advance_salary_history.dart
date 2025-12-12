import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/advance_salary/domain/entities/advance.dart';
import 'package:hrmware/features/advance_salary/presentation/blocs/advance_bloc.dart';
import 'package:hrmware/features/advance_salary/presentation/screens/advance_details_screen.dart';
import 'package:hrmware/widget/custom_badges.dart';
import 'package:hrmware/widget/custom_divider.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class AdvanceSalaryHistory extends StatefulWidget {
  const AdvanceSalaryHistory({super.key});

  @override
  State<AdvanceSalaryHistory> createState() => _AdvanceSalaryHistoryState();
}

class _AdvanceSalaryHistoryState extends State<AdvanceSalaryHistory> with AutomaticKeepAliveClientMixin {
  final PagingController<int, Advance> _pagingController = PagingController(firstPageKey: 1);
  late final AdvanceBloc _advanceBloc;

  @override
  void initState() {
    _advanceBloc = context.read<AdvanceBloc>();
    _pagingController.addPageRequestListener((pageKey) {
      _advanceBloc.add(FetchAdvanceEvent(pageKey: pageKey));
    });
    super.initState();
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return BlocConsumer(
      bloc: _advanceBloc,
      listener: (context, state) {
        if (state is AdvanceLoaded) {
          final isLastPage = state.isLastPage;
          if (isLastPage) {
            _pagingController.appendLastPage(state.items);
          } else {
            _pagingController.appendPage(state.items, state.pageKey + 1);
          }
        } else if (state is AdvanceError) {
          _pagingController.error = state.message;
        }
      },
      builder: (context, state) {
        return RefreshIndicator(
          onRefresh: () async {
            _pagingController.refresh();
          },
          child: PagedListView(
            pagingController: _pagingController,
            builderDelegate: PagedChildBuilderDelegate<Advance>(
              newPageProgressIndicatorBuilder: (context) =>
                  LoadingAnimationWidget.beat(color: context.colorScheme.primary, size: AppConstants.size24),
              itemBuilder: (context, item, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: _advanceSalaryCard(
                    item.advanceRequestsUuid ?? '',
                    item.requestId ?? '',
                    Helper.getFormattedDate(item.createdAt ?? ''),
                    item.amount ?? '',
                    item.status ?? '',
                    item.returnType ?? '',
                    item.repaymentPlan ?? '',
                    item.numInstallments.toString(),
                    Helper.getFormattedDate(item.firstDeductionMonth ?? ''),
                    item.deductionPerCycle ?? '',
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _advanceSalaryCard(
    String advanceRequestUuid,
    String requestId,
    String requestDate,
    String amount,
    String status,
    String returnType,
    String repaymentPlan,
    String installments,
    String firstDeduction,
    String deductionCycle,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) {
              return AdvanceDetailsScreen(requestUuid: advanceRequestUuid);
            },
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: context.colorScheme.onSecondary,
          borderRadius: const BorderRadius.all(Radius.circular(12)),
          boxShadow: [BoxShadow(color: ColorPalette.label.withValues(alpha: 0.1), spreadRadius: 1, blurRadius: 5, offset: const Offset(0, 0))],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Request ID',
                      style: context.textTheme.labelMedium?.copyWith(color: ColorPalette.label, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                    const Gap(AppConstants.spacing5),
                    Text(requestId, style: context.textTheme.displaySmall?.copyWith(fontSize: 15, fontWeight: FontWeight.bold)),
                  ],
                ),
                CustomBadges(
                  title: status,
                  backGroundColor: status == 'approved'
                      ? ColorPalette.greenContainer
                      : status == 'pending'
                      ? ColorPalette.yellowContainer
                      : status == 'rejected'
                      ? ColorPalette.redContainer
                      : ColorPalette.greenContainer,
                  textColor: status == 'approved'
                      ? ColorPalette.approved
                      : status == 'pending'
                      ? ColorPalette.inProgress
                      : status == 'rejected'
                      ? ColorPalette.error
                      : ColorPalette.approved,
                  isBold: true,
                ),
              ],
            ),
            const Gap(AppConstants.spacing10),
            const CustomDivider(dividerColor: ColorPalette.border, thickness: 1),
            const Gap(AppConstants.spacing10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Request Date',
                      style: context.textTheme.labelMedium?.copyWith(color: ColorPalette.label, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                    const Gap(AppConstants.spacing5),
                    Text(requestDate, style: context.textTheme.displaySmall?.copyWith(fontSize: 15, fontWeight: FontWeight.bold)),
                    const Gap(AppConstants.spacing20),
                    Text(
                      'Return Type',
                      style: context.textTheme.labelMedium?.copyWith(color: ColorPalette.label, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                    const Gap(AppConstants.spacing5),
                    Text(returnType, style: context.textTheme.displaySmall?.copyWith(fontSize: 15, fontWeight: FontWeight.bold)),
                    const Gap(AppConstants.spacing20),
                    Text(
                      'Installments',
                      style: context.textTheme.labelMedium?.copyWith(color: ColorPalette.label, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                    const Gap(AppConstants.spacing5),
                    Text(installments, style: context.textTheme.displaySmall?.copyWith(fontSize: 15, fontWeight: FontWeight.bold)),
                    const Gap(AppConstants.spacing20),
                    Text(
                      'Deduction/Cycle',
                      style: context.textTheme.labelMedium?.copyWith(color: ColorPalette.label, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                    const Gap(AppConstants.spacing5),
                    Text(deductionCycle, style: context.textTheme.displaySmall?.copyWith(fontSize: 15, fontWeight: FontWeight.bold)),
                    const Gap(AppConstants.spacing20),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Amount',
                      style: context.textTheme.labelMedium?.copyWith(color: ColorPalette.label, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                    const Gap(AppConstants.spacing5),
                    Text(amount, style: context.textTheme.displaySmall?.copyWith(fontSize: 15, fontWeight: FontWeight.bold)),
                    const Gap(AppConstants.spacing20),
                    Text(
                      'Repayment Plan',
                      style: context.textTheme.labelMedium?.copyWith(color: ColorPalette.label, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                    const Gap(AppConstants.spacing5),
                    Text(repaymentPlan, style: context.textTheme.displaySmall?.copyWith(fontSize: 15, fontWeight: FontWeight.bold)),
                    const Gap(AppConstants.spacing20),
                    firstDeduction.isNotEmpty
                        ? Text(
                            'First Deduction',
                            style: context.textTheme.labelMedium?.copyWith(color: ColorPalette.label, fontSize: 12, fontWeight: FontWeight.bold),
                          )
                        : const SizedBox(),
                    firstDeduction.isNotEmpty ? const Gap(AppConstants.spacing5) : const SizedBox(),
                    firstDeduction.isNotEmpty
                        ? Text(firstDeduction, style: context.textTheme.displaySmall?.copyWith(fontSize: 15, fontWeight: FontWeight.bold))
                        : const SizedBox(),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

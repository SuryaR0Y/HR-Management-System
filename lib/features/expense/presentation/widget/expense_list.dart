import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/expense/domain/entities/expense.dart';
import 'package:hrmware/features/expense/presentation/blocs/expense_bloc.dart';
import 'package:hrmware/features/expense/presentation/screens/expense_details_screen.dart';
import 'package:hrmware/widget/custom_badges.dart';
import 'package:hrmware/widget/custom_divider.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class ExpenseList extends StatefulWidget {
  const ExpenseList({super.key});

  @override
  State<ExpenseList> createState() => _ExpenseListState();
}

class _ExpenseListState extends State<ExpenseList> with AutomaticKeepAliveClientMixin {
  final PagingController<int, Expense> _pagingController = PagingController(firstPageKey: 1);
  late final ExpenseBloc _expenseBloc;

  @override
  void initState() {
    _expenseBloc = context.read<ExpenseBloc>();
    _pagingController.addPageRequestListener((pageKey) {
      _expenseBloc.add(FetchExpenseEvent(pageKey: pageKey));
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
    return BlocConsumer<ExpenseBloc, ExpenseState>(
        bloc: _expenseBloc,
        listener: (context, state) {
          if (state is ExpenseLoaded) {
            final isLastPage = state.isLastPage;
            if (isLastPage) {
              _pagingController.appendLastPage(state.items);
            } else {
              _pagingController.appendPage(state.items, state.pageKey + 1);
            }
          } else if (state is ExpenseError) {
            _pagingController.error = state.message;
          }
        },
        builder: (context, state) {
          return RefreshIndicator(
            onRefresh: () async {
              _pagingController.refresh();
              _expenseBloc.add(const FetchExpenseEvent(pageKey: 1));
            },
            child: PagedListView(
                pagingController: _pagingController,
                builderDelegate: PagedChildBuilderDelegate<Expense>(
                  newPageProgressIndicatorBuilder: (context) => LoadingAnimationWidget.beat(
                    color: context.colorScheme.primary,
                    size: AppConstants.size24,
                  ),
                  itemBuilder: (context, item, index) {
                    return _expenseCard(
                      context,
                      item.expenseId ?? '',
                      item.reimbursementDetailsUuid ?? '',
                      item.description ?? 'N/A',
                      item.employeeId ?? '',
                      item.status ?? '',
                      item.reimburseAmount ?? '',
                      item.amount ?? '',
                      item.approvedBy ?? '',
                      item.approvedAt ?? '',
                    );
                  },
                )),
          );
        });
  }
}

Widget _expenseCard(
  BuildContext context,
  String expenseId,
  String requestId,
  String description,
  String employeeId,
  String status,
  String reimbursementAmount,
  String amountApproved,
  String approvedBy,
  String approvedDate,
) {
  return GestureDetector(
    onTap: () {
      Navigator.of(context).push(MaterialPageRoute(
        builder: (context) {
          return ExpenseDetailsScreen(
            requestId: requestId,
          );
        },
      ));
    },
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: context.colorScheme.onSecondary,
          borderRadius: const BorderRadius.all(Radius.circular(12)),
          boxShadow: [
            BoxShadow(
              color: ColorPalette.label.withValues(alpha: 0.1),
              spreadRadius: 1,
              blurRadius: 5,
              offset: const Offset(0, 0),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
                      style: context.textTheme.labelMedium?.copyWith(
                        color: ColorPalette.label,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Gap(AppConstants.spacing5),
                    Text(
                      expenseId,
                      style: context.textTheme.displaySmall?.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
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
                )
              ],
            ),
            const Gap(AppConstants.spacing10),
            const CustomDivider(
              dividerColor: ColorPalette.border,
              thickness: 1,
            ),
            const Gap(AppConstants.spacing10),
            description.isNotEmpty
                ? Text(
                    'Description',
                    style: context.textTheme.labelMedium?.copyWith(
                      color: ColorPalette.label,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                : const SizedBox(),
            description.isNotEmpty ? const Gap(AppConstants.spacing5) : const SizedBox(),
            description.isNotEmpty
                ? Text(
                    description,
                    style: context.textTheme.displaySmall?.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                : const SizedBox(),
            description.isNotEmpty ? const Gap(AppConstants.spacing20) : const SizedBox(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Reimbursement Amount',
                      style: context.textTheme.labelMedium?.copyWith(
                        color: ColorPalette.label,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Gap(AppConstants.spacing5),
                    Text(
                      reimbursementAmount,
                      style: context.textTheme.displaySmall?.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Amount Approved',
                      style: context.textTheme.labelMedium?.copyWith(
                        color: ColorPalette.label,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Gap(AppConstants.spacing5),
                    Text(
                      amountApproved,
                      style: context.textTheme.displaySmall?.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            status == 'approved' || status == 'paid' ? const Gap(AppConstants.spacing20) : const Gap(AppConstants.spacing10),
            status == 'approved' || status == 'paid'
                ? const CustomDivider(
                    dividerColor: ColorPalette.border,
                    thickness: 1,
                  )
                : const SizedBox(),
            status == 'approved' || status == 'paid' ? const Gap(AppConstants.spacing10) : const SizedBox(),
            status == 'approved' || status == 'paid'
                ? Row(
                    children: [
                      Text(
                        'Approved By:',
                        style: context.textTheme.labelMedium?.copyWith(
                          color: ColorPalette.label,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Gap(AppConstants.spacing5),
                      Text(
                        approvedBy,
                        style: context.textTheme.labelMedium?.copyWith(
                          color: ColorPalette.label,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  )
                : const SizedBox(),
            status == 'approved' || status == 'paid' ? const Gap(AppConstants.spacing5) : const SizedBox(),
            status == 'approved' || status == 'paid'
                ? Row(
                    children: [
                      Text(
                        'Approved Date:',
                        style: context.textTheme.labelMedium?.copyWith(
                          color: ColorPalette.label,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Gap(AppConstants.spacing5),
                      Text(
                        Helper.getFormattedDate(approvedDate),
                        style: context.textTheme.labelMedium?.copyWith(
                          color: ColorPalette.label,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  )
                : const SizedBox(),
          ],
        ),
      ),
    ),
  );
}

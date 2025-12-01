import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/expense/domain/entities/expense_details.dart';
import 'package:hrmware/features/expense/presentation/blocs/expense_bloc.dart';
import 'package:hrmware/features/expense/presentation/widget/expense_item_container.dart';
import 'package:hrmware/widget/custom_badges.dart';
import 'package:hrmware/widget/custom_divider.dart';
import 'package:loader_overlay/loader_overlay.dart';

class ExpenseDetailsScreen extends StatefulWidget {
  const ExpenseDetailsScreen({
    super.key,
    required this.requestId,
  });

  final String requestId;

  @override
  State<ExpenseDetailsScreen> createState() => _ExpenseDetailsScreenState();
}

class _ExpenseDetailsScreenState extends State<ExpenseDetailsScreen> {
  late final ExpenseBloc _expenseBloc;
  ExpenseDetails expenseDetails = ExpenseDetails(expenseList: []);

  @override
  void initState() {
    super.initState();
    _expenseBloc = context.read<ExpenseBloc>();
    _expenseBloc.add(FetchExpenseDetails(requestId: widget.requestId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: context.colorScheme.onSecondary,
        title: Text('Expense Details',
            style: context.textTheme.titleMedium!.copyWith(color: context.colorScheme.onPrimary, fontWeight: FontWeight.bold)),
        leading: BackButton(
          color: context.colorScheme.onPrimary,
        ),
      ),
      body: BlocConsumer<ExpenseBloc, ExpenseState>(
          bloc: _expenseBloc,
          listener: (context, state) {
            if (state is ExpenseDetailsLoading) {
              context.loaderOverlay.show();
            }
            if (state is ExpenseError) {
              context.loaderOverlay.hide();
              context.showSnackBar(state.message);
            }
            if (state is ExpenseDetailsLoaded) {
              expenseDetails = state.items;
              context.loaderOverlay.hide();
            }
          },
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(16),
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
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Employee Name',
                              style: context.textTheme.labelMedium?.copyWith(
                                color: ColorPalette.label,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Gap(AppConstants.spacing5),
                            Text(
                              expenseDetails.createdBy ?? '',
                              style: context.textTheme.displaySmall?.copyWith(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            )
                          ],
                        ),
                        CustomBadges(
                          title: expenseDetails.status ?? '',
                          backGroundColor: expenseDetails.status == 'approved'
                              ? ColorPalette.greenContainer
                              : expenseDetails.status == 'pending'
                                  ? ColorPalette.yellowContainer
                                  : expenseDetails.status == 'rejected'
                                      ? ColorPalette.redContainer
                                      : ColorPalette.greenContainer,
                          textColor: expenseDetails.status == 'approved'
                              ? ColorPalette.approved
                              : expenseDetails.status == 'pending'
                                  ? ColorPalette.inProgress
                                  : expenseDetails.status == 'rejected'
                                      ? ColorPalette.error
                                      : ColorPalette.approved,
                          isBold: true,
                        )
                      ],
                    ),
                    const Gap(AppConstants.spacing20),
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
                              expenseDetails.reimburseAmount ?? '',
                              style: context.textTheme.displaySmall?.copyWith(
                                color: ColorPalette.primary,
                                fontSize: 18,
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
                              expenseDetails.amount ?? '',
                              style: context.textTheme.displaySmall?.copyWith(
                                color: ColorPalette.approved,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Gap(AppConstants.spacing20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Date',
                              style: context.textTheme.labelMedium?.copyWith(
                                color: ColorPalette.label,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Gap(AppConstants.spacing5),
                            Text(
                              Helper.getFormattedDate(expenseDetails.date ?? ''),
                              style: context.textTheme.displaySmall?.copyWith(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        expenseDetails.approvedBy != null
                            ? Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Approved By',
                                    style: context.textTheme.labelMedium?.copyWith(
                                      color: ColorPalette.label,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const Gap(AppConstants.spacing5),
                                  Text(
                                    expenseDetails.approvedBy ?? '',
                                    style: context.textTheme.displaySmall?.copyWith(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              )
                            : const SizedBox(),
                      ],
                    ),
                    expenseDetails.approvedAt != null ? const Gap(AppConstants.spacing20) : const SizedBox(),
                    expenseDetails.approvedAt != null
                        ? Text(
                            'Approved at',
                            style: context.textTheme.labelMedium?.copyWith(
                              color: ColorPalette.label,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          )
                        : const SizedBox(),
                    expenseDetails.approvedAt != null ? const Gap(AppConstants.spacing5) : const SizedBox(),
                    expenseDetails.approvedAt != null
                        ? Text(
                            Helper.getFormattedDate(expenseDetails.approvedAt ?? ''),
                            style: context.textTheme.displaySmall?.copyWith(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          )
                        : const SizedBox(),
                    const Gap(AppConstants.spacing20),
                    const CustomDivider(
                      dividerColor: ColorPalette.border,
                      thickness: 1,
                    ),
                    const Gap(AppConstants.spacing10),
                    Text(
                      'Items',
                      style: context.textTheme.displaySmall?.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Gap(AppConstants.spacing10),
                    if (expenseDetails.expenseList.isNotEmpty)
                      for (int index = 0; index < expenseDetails.expenseList.length; index++) ...[
                        ExpenseItemContainer(
                          itemIndex: (index + 1).toString(),
                          title: expenseDetails.expenseList[index].type ?? '',
                          amount: expenseDetails.expenseList[index].amount ?? '',
                          date: expenseDetails.expenseList[index].date ?? '',
                          description: expenseDetails.expenseList[index].description ?? '',
                          pdf: expenseDetails.expenseList[index].attachment ?? '',
                          attachmentUrl: expenseDetails.expenseList[index].expenseAttachmentUrl ?? '',
                        ),
                        const Gap(AppConstants.spacing20),
                      ]
                    else
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Text(
                            'No Items found',
                            style: context.textTheme.labelMedium?.copyWith(
                              color: ColorPalette.label,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      )
                  ],
                ),
              ),
            );
          }),
    );
  }
}

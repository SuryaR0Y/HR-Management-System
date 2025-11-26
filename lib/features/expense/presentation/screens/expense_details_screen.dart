import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/expense/presentation/widget/expense_item_container.dart';
import 'package:hrmware/widget/custom_badges.dart';
import 'package:hrmware/widget/custom_divider.dart';

class ExpenseDetailsScreen extends StatefulWidget {
  const ExpenseDetailsScreen(
      {super.key,
      required this.requestId,
      required this.description,
      required this.employeeId,
      required this.status,
      required this.statusBackground,
      required this.statusTextColor,
      required this.reimbursementAmount,
      required this.amountApproved,
      required this.approvedBy,
      required this.approvedDate,
      required this.approvedTime,
      required this.items});

  final String requestId;
  final String description;
  final String employeeId;
  final String status;
  final Color statusBackground;
  final Color statusTextColor;
  final String reimbursementAmount;
  final String amountApproved;
  final String approvedBy;
  final String approvedDate;
  final String approvedTime;
  final List items;

  @override
  State<ExpenseDetailsScreen> createState() => _ExpenseDetailsScreenState();
}

class _ExpenseDetailsScreenState extends State<ExpenseDetailsScreen> {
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
      body: Padding(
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
                        widget.requestId,
                        style: context.textTheme.displaySmall?.copyWith(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    ],
                  ),
                  CustomBadges(
                    title: widget.status,
                    backGroundColor: widget.statusBackground,
                    textColor: widget.statusTextColor,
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
                        widget.reimbursementAmount,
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
                        widget.amountApproved,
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
                        widget.approvedDate,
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
                        'Approved By',
                        style: context.textTheme.labelMedium?.copyWith(
                          color: ColorPalette.label,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Gap(AppConstants.spacing5),
                      Text(
                        widget.approvedBy,
                        style: context.textTheme.displaySmall?.copyWith(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const Gap(AppConstants.spacing20),
              Text(
                'Approved at',
                style: context.textTheme.labelMedium?.copyWith(
                  color: ColorPalette.label,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Gap(AppConstants.spacing5),
              Text(
                '${widget.approvedDate}, ${widget.approvedTime}',
                style: context.textTheme.displaySmall?.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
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
              if (widget.items.isNotEmpty)
                for (int index = 0; index < widget.items.length; index++) ...[
                  ExpenseItemContainer(
                    itemIndex: widget.items[index]['index'],
                    title: widget.items[index]['title'],
                    amount: widget.items[index]['amount'],
                    date: widget.items[index]['date'],
                    description: widget.items[index]['description'],
                    pdf: widget.items[index]['pdf'],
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
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/constants/list_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/expense/presentation/screens/expense_details_screen.dart';
import 'package:hrmware/widget/custom_badges.dart';
import 'package:hrmware/widget/custom_divider.dart';

class ExpenseList extends StatefulWidget {
  const ExpenseList({super.key});

  @override
  State<ExpenseList> createState() => _ExpenseListState();
}

class _ExpenseListState extends State<ExpenseList> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ListView.builder(
        itemCount: ListConstants.expenseData.length,
        itemBuilder: (context, index) {
          return _expenseCard(
            ListConstants.expenseData[index]['requestId'],
            ListConstants.expenseData[index]['description'],
            ListConstants.expenseData[index]['employeeId'],
            ListConstants.expenseData[index]['status'],
            ListConstants.expenseData[index]['statusBackground'],
            ListConstants.expenseData[index]['statusTextColor'],
            ListConstants.expenseData[index]['expenseAmount'],
            ListConstants.expenseData[index]['AmountApproved'],
            ListConstants.expenseData[index]['isApproved'],
            ListConstants.expenseData[index]['approvedBy'],
            ListConstants.expenseData[index]['approvedDate'],
            ListConstants.expenseData[index]['approvedTime'],
            ListConstants.expenseData[index]['items'],
          );
        },
      ),
    );
  }

  Widget _expenseCard(
    String requestId,
    String description,
    String employeeId,
    String status,
    Color statusBackground,
    Color statusTextColor,
    String reimbursementAmount,
    String amountApproved,
    bool isApproved,
    String approvedBy,
    String approvedDate,
    String approvedTime,
    List items,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(
          builder: (context) {
            return ExpenseDetailsScreen(
              requestId: requestId,
              description: description,
              employeeId: employeeId,
              status: status,
              statusBackground: statusBackground,
              statusTextColor: statusTextColor,
              reimbursementAmount: reimbursementAmount,
              amountApproved: amountApproved,
              approvedBy: approvedBy,
              approvedDate: approvedDate,
              approvedTime: approvedTime,
              items: items,
            );
          },
        ));
      },
      child: Padding(
        padding: const EdgeInsets.only(bottom: 20),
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
                        requestId,
                        style: context.textTheme.displaySmall?.copyWith(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  CustomBadges(
                    title: status,
                    backGroundColor: statusBackground,
                    textColor: statusTextColor,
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
              Text(
                description,
                style: context.textTheme.labelMedium?.copyWith(
                  color: ColorPalette.label,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Gap(AppConstants.spacing5),
              Text(
                description,
                style: context.textTheme.displaySmall?.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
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
              isApproved ? const Gap(AppConstants.spacing20) : const Gap(AppConstants.spacing10),
              isApproved
                  ? const CustomDivider(
                      dividerColor: ColorPalette.border,
                      thickness: 1,
                    )
                  : const SizedBox(),
              isApproved ? const Gap(AppConstants.spacing10) : const SizedBox(),
              isApproved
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
                          '$approvedBy $employeeId',
                          style: context.textTheme.labelMedium?.copyWith(
                            color: ColorPalette.label,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    )
                  : const SizedBox(),
              isApproved ? const Gap(AppConstants.spacing5) : const SizedBox(),
              isApproved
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
                          approvedDate,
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
}

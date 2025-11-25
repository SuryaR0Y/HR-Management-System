import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/constants/list_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/advance_salary/presentation/screens/advance_details_screen.dart';
import 'package:hrmware/widget/custom_badges.dart';
import 'package:hrmware/widget/custom_divider.dart';

class AdvanceSalaryHistory extends StatefulWidget {
  const AdvanceSalaryHistory({super.key});

  @override
  State<AdvanceSalaryHistory> createState() => _AdvanceSalaryHistoryState();
}

class _AdvanceSalaryHistoryState extends State<AdvanceSalaryHistory> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ListView.builder(
        itemCount: ListConstants.advanceSalaryData.length,
        itemBuilder: (context, index) {
          return _advanceSalaryCard(
            ListConstants.advanceSalaryData[index]['requestId'],
            ListConstants.advanceSalaryData[index]['requestDate'],
            ListConstants.advanceSalaryData[index]['amount'],
            ListConstants.advanceSalaryData[index]['status'],
            ListConstants.advanceSalaryData[index]['statusBackground'],
            ListConstants.advanceSalaryData[index]['statusTextColor'],
            ListConstants.advanceSalaryData[index]['returnType'],
            ListConstants.advanceSalaryData[index]['repaymentPlan'],
            ListConstants.advanceSalaryData[index]['installments'],
            ListConstants.advanceSalaryData[index]['firstDeduction'],
            ListConstants.advanceSalaryData[index]['deductionCycle'],
          );
        },
      ),
    );
  }

  Widget _advanceSalaryCard(
    String requestId,
    String requestDate,
    String amount,
    String status,
    Color statusBackground,
    Color statusTextColor,
    String returnType,
    String repaymentPlan,
    String installments,
    String firstDeduction,
    String deductionCycle,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(
          builder: (context) {
            return AdvanceDetailsScreen(
              requestId: requestId,
              requestDate: requestDate,
              amount: amount,
              status: status,
              statusBackground: statusBackground,
              statusTextColor: statusTextColor,
              returnType: returnType,
              repaymentPlan: repaymentPlan,
              installments: installments,
              firstDeduction: firstDeduction,
              deductionCycle: deductionCycle,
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Request Date',
                        style: context.textTheme.labelMedium?.copyWith(
                          color: ColorPalette.label,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Gap(AppConstants.spacing5),
                      Text(
                        requestDate,
                        style: context.textTheme.displaySmall?.copyWith(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Gap(AppConstants.spacing20),
                      Text(
                        'Return Type',
                        style: context.textTheme.labelMedium?.copyWith(
                          color: ColorPalette.label,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Gap(AppConstants.spacing5),
                      Text(
                        returnType,
                        style: context.textTheme.displaySmall?.copyWith(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Gap(AppConstants.spacing20),
                      Text(
                        'Installments',
                        style: context.textTheme.labelMedium?.copyWith(
                          color: ColorPalette.label,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Gap(AppConstants.spacing5),
                      Text(
                        installments,
                        style: context.textTheme.displaySmall?.copyWith(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Gap(AppConstants.spacing20),
                      Text(
                        'Deduction/Cycle',
                        style: context.textTheme.labelMedium?.copyWith(
                          color: ColorPalette.label,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Gap(AppConstants.spacing5),
                      Text(
                        deductionCycle,
                        style: context.textTheme.displaySmall?.copyWith(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Gap(AppConstants.spacing20),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Amount',
                        style: context.textTheme.labelMedium?.copyWith(
                          color: ColorPalette.label,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Gap(AppConstants.spacing5),
                      Text(
                        amount,
                        style: context.textTheme.displaySmall?.copyWith(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Gap(AppConstants.spacing20),
                      Text(
                        'Repayment Plan',
                        style: context.textTheme.labelMedium?.copyWith(
                          color: ColorPalette.label,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Gap(AppConstants.spacing5),
                      Text(
                        repaymentPlan,
                        style: context.textTheme.displaySmall?.copyWith(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Gap(AppConstants.spacing20),
                      Text(
                        'First Deduction',
                        style: context.textTheme.labelMedium?.copyWith(
                          color: ColorPalette.label,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Gap(AppConstants.spacing5),
                      Text(
                        firstDeduction,
                        style: context.textTheme.displaySmall?.copyWith(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

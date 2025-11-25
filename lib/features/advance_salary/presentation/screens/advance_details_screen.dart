import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/widget/custom_badges.dart';
import 'package:hrmware/widget/custom_divider.dart';

class AdvanceDetailsScreen extends StatefulWidget {
  const AdvanceDetailsScreen(
      {super.key,
      required this.requestId,
      required this.requestDate,
      required this.amount,
      required this.status,
      required this.statusBackground,
      required this.statusTextColor,
      required this.returnType,
      required this.repaymentPlan,
      required this.installments,
      required this.firstDeduction,
      required this.deductionCycle});

  final String requestId;
  final String requestDate;
  final String amount;
  final String status;
  final Color statusBackground;
  final Color statusTextColor;
  final String returnType;
  final String repaymentPlan;
  final String installments;
  final String firstDeduction;
  final String deductionCycle;

  @override
  State<AdvanceDetailsScreen> createState() => _AdvanceDetailsScreenState();
}

class _AdvanceDetailsScreenState extends State<AdvanceDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: context.colorScheme.onSecondary,
        title: Text('Advance Salary Details',
            style: context.textTheme.titleMedium!.copyWith(color: context.colorScheme.onPrimary, fontWeight: FontWeight.bold)),
        leading: BackButton(
          color: context.colorScheme.onPrimary,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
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
                            'Request Date',
                            style: context.textTheme.labelMedium?.copyWith(
                              color: ColorPalette.label,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Gap(AppConstants.spacing5),
                          Text(
                            widget.requestDate,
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
                            widget.returnType,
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
                            widget.installments,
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
                            widget.deductionCycle,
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
                            widget.amount,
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
                            widget.repaymentPlan,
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
                            widget.firstDeduction,
                            style: context.textTheme.displaySmall?.copyWith(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const CustomDivider(
                    dividerColor: ColorPalette.border,
                    thickness: 1,
                  ),
                  const Gap(AppConstants.spacing10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Status : ',
                        style: context.textTheme.labelMedium?.copyWith(
                          color: ColorPalette.label,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      CustomBadges(
                        title: widget.status,
                        backGroundColor: widget.statusBackground,
                        textColor: widget.statusTextColor,
                        isBold: true,
                      )
                    ],
                  ),
                  const Gap(AppConstants.spacing10),
                ],
              ),
            ),
            const Gap(AppConstants.spacing20),
            Container(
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
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Reason for Advance",
                      style: context.textTheme.labelMedium?.copyWith(
                        color: ColorPalette.label,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const Gap(AppConstants.spacing10),
                  Text(
                    "I am requesting an advance on my salary to cover unexpected medical expenses for a family member. "
                    "This financial assistance would be greatly appreciated to manage the situation without undue stress.",
                    style: context.textTheme.bodyMedium?.copyWith(
                      fontSize: 14,
                      height: 1.4,
                      color: context.colorScheme.onPrimary,
                    ),
                  ),
                  const Gap(AppConstants.spacing20),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Supporting Document",
                      style: context.textTheme.labelMedium?.copyWith(
                        color: ColorPalette.label,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const Gap(AppConstants.spacing10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: ColorPalette.border, width: 1),
                      color: context.colorScheme.onSecondary,
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.red.withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.picture_as_pdf,
                            color: Colors.red,
                            size: 28,
                          ),
                        ),
                        const Gap(12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "medical_bill.pdf",
                              style: context.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            const Gap(4),
                            Text(
                              "128 KB",
                              style: context.textTheme.labelMedium?.copyWith(
                                color: ColorPalette.label,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        InkWell(
                          onTap: () {},
                          child: const Icon(
                            Icons.download_rounded,
                            color: ColorPalette.label,
                            size: 24,
                          ),
                        )
                      ],
                    ),
                  ),
                  const Gap(10),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/advance_salary/domain/entities/advance_details.dart';
import 'package:hrmware/features/advance_salary/presentation/blocs/advance_bloc.dart';
import 'package:hrmware/widget/custom_badges.dart';
import 'package:hrmware/widget/custom_divider.dart';
import 'package:loader_overlay/loader_overlay.dart';

class AdvanceDetailsScreen extends StatefulWidget {
  const AdvanceDetailsScreen({super.key, required this.requestUuid});

  final String requestUuid;

  @override
  State<AdvanceDetailsScreen> createState() => _AdvanceDetailsScreenState();
}

class _AdvanceDetailsScreenState extends State<AdvanceDetailsScreen> {
  late final AdvanceBloc _advanceBloc;
  AdvanceDetails advanceDetails = AdvanceDetails();

  @override
  void initState() {
    super.initState();
    _advanceBloc = context.read<AdvanceBloc>();
    _advanceBloc.add(FetchAdvanceDetails(requestId: widget.requestUuid));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: context.colorScheme.onSecondary,
        title: Text(
          'Advance Salary Details',
          style: context.textTheme.titleMedium!.copyWith(color: context.colorScheme.onPrimary, fontWeight: FontWeight.bold),
        ),
        leading: BackButton(color: context.colorScheme.onPrimary),
      ),
      body: BlocConsumer<AdvanceBloc, AdvanceState>(
        bloc: _advanceBloc,
        listener: (context, state) {
          if (state is AdvanceDetailsLoading) {
            context.loaderOverlay.show();
          }
          if (state is AdvanceError) {
            context.loaderOverlay.hide();
            context.showSnackBar(state.message);
          }
          if (state is AdvanceDetailsLoaded) {
            advanceDetails = state.items;
            context.loaderOverlay.hide();
          }
        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: context.colorScheme.onSecondary,
                    borderRadius: const BorderRadius.all(Radius.circular(12)),
                    boxShadow: [
                      BoxShadow(color: ColorPalette.label.withValues(alpha: 0.1), spreadRadius: 1, blurRadius: 5, offset: const Offset(0, 0)),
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
                                style: context.textTheme.labelMedium?.copyWith(color: ColorPalette.label, fontSize: 12, fontWeight: FontWeight.bold),
                              ),
                              const Gap(AppConstants.spacing5),
                              Text(
                                Helper.getFormattedDate(advanceDetails.createdAt ?? ''),
                                style: context.textTheme.displaySmall?.copyWith(fontSize: 15, fontWeight: FontWeight.bold),
                              ),
                              const Gap(AppConstants.spacing20),
                              Text(
                                'Return Type',
                                style: context.textTheme.labelMedium?.copyWith(color: ColorPalette.label, fontSize: 12, fontWeight: FontWeight.bold),
                              ),
                              const Gap(AppConstants.spacing5),
                              Text(
                                advanceDetails.returnType ?? '',
                                style: context.textTheme.displaySmall?.copyWith(fontSize: 15, fontWeight: FontWeight.bold),
                              ),
                              const Gap(AppConstants.spacing20),
                              Text(
                                'Installments',
                                style: context.textTheme.labelMedium?.copyWith(color: ColorPalette.label, fontSize: 12, fontWeight: FontWeight.bold),
                              ),
                              const Gap(AppConstants.spacing5),
                              Text(
                                advanceDetails.numInstallments.toString(),
                                style: context.textTheme.displaySmall?.copyWith(fontSize: 15, fontWeight: FontWeight.bold),
                              ),
                              const Gap(AppConstants.spacing20),
                              Text(
                                'Deduction/Cycle',
                                style: context.textTheme.labelMedium?.copyWith(color: ColorPalette.label, fontSize: 12, fontWeight: FontWeight.bold),
                              ),
                              const Gap(AppConstants.spacing5),
                              Text(
                                advanceDetails.deductionPerCycle ?? '',
                                style: context.textTheme.displaySmall?.copyWith(fontSize: 15, fontWeight: FontWeight.bold),
                              ),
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
                              Text(
                                advanceDetails.amount ?? '',
                                style: context.textTheme.displaySmall?.copyWith(fontSize: 15, fontWeight: FontWeight.bold),
                              ),
                              const Gap(AppConstants.spacing20),
                              Text(
                                'Repayment Plan',
                                style: context.textTheme.labelMedium?.copyWith(color: ColorPalette.label, fontSize: 12, fontWeight: FontWeight.bold),
                              ),
                              const Gap(AppConstants.spacing5),
                              Text(
                                advanceDetails.repaymentPlan ?? '',
                                style: context.textTheme.displaySmall?.copyWith(fontSize: 15, fontWeight: FontWeight.bold),
                              ),
                              const Gap(AppConstants.spacing20),
                              advanceDetails.firstDeductionMonth != null
                                  ? Text(
                                      'First Deduction',
                                      style: context.textTheme.labelMedium?.copyWith(
                                        color: ColorPalette.label,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    )
                                  : const SizedBox(),
                              advanceDetails.firstDeductionMonth != null ? const Gap(AppConstants.spacing5) : const SizedBox(),
                              advanceDetails.firstDeductionMonth != null
                                  ? Text(
                                      Helper.getFormattedDate(advanceDetails.firstDeductionMonth ?? ''),
                                      style: context.textTheme.displaySmall?.copyWith(fontSize: 15, fontWeight: FontWeight.bold),
                                    )
                                  : const SizedBox(),
                            ],
                          ),
                        ],
                      ),
                      const CustomDivider(dividerColor: ColorPalette.border, thickness: 1),
                      const Gap(AppConstants.spacing10),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            'Status :  ',
                            style: context.textTheme.labelMedium?.copyWith(color: ColorPalette.label, fontSize: 12, fontWeight: FontWeight.bold),
                          ),
                          CustomBadges(
                            title: advanceDetails.status ?? '',
                            backGroundColor: advanceDetails.status == 'approved'
                                ? ColorPalette.greenContainer
                                : advanceDetails.status == 'pending'
                                ? ColorPalette.yellowContainer
                                : advanceDetails.status == 'rejected'
                                ? ColorPalette.redContainer
                                : ColorPalette.greenContainer,
                            textColor: advanceDetails.status == 'approved'
                                ? ColorPalette.approved
                                : advanceDetails.status == 'pending'
                                ? ColorPalette.inProgress
                                : advanceDetails.status == 'rejected'
                                ? ColorPalette.error
                                : ColorPalette.approved,
                            isBold: true,
                          ),
                        ],
                      ),
                      const Gap(AppConstants.spacing10),
                    ],
                  ),
                ),
                const Gap(AppConstants.spacing20),
                if (advanceDetails.reason != null && advanceDetails.attachmentPathUrl != null) ...[
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: context.colorScheme.onSecondary,
                      borderRadius: const BorderRadius.all(Radius.circular(12)),
                      boxShadow: [
                        BoxShadow(color: ColorPalette.label.withValues(alpha: 0.1), spreadRadius: 1, blurRadius: 5, offset: const Offset(0, 0)),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (advanceDetails.reason != null) ...[
                          advanceDetails.reason!.isNotEmpty
                              ? Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    "Reason for Advance",
                                    style: context.textTheme.labelMedium?.copyWith(
                                      color: ColorPalette.label,
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                )
                              : const SizedBox(),
                          advanceDetails.reason!.isNotEmpty ? const Gap(AppConstants.spacing10) : const SizedBox(),
                          advanceDetails.reason!.isNotEmpty
                              ? Text(
                                  advanceDetails.reason ?? '',
                                  style: context.textTheme.bodyMedium?.copyWith(
                                    fontSize: 14,
                                    height: 1.4,
                                    color: context.colorScheme.onPrimary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                )
                              : const SizedBox(),
                          advanceDetails.reason!.isNotEmpty ? const Gap(AppConstants.spacing20) : const SizedBox(),
                        ],
                        if (advanceDetails.attachmentPathUrl != null) ...[
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "Supporting Document",
                              style: context.textTheme.labelMedium?.copyWith(color: ColorPalette.label, fontSize: 13, fontWeight: FontWeight.bold),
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
                                  decoration: BoxDecoration(color: Colors.red.withValues(alpha: 0.1), shape: BoxShape.circle),
                                  child: const Icon(Icons.picture_as_pdf, color: Colors.red, size: 28),
                                ),
                                const Gap(12),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      advanceDetails.attachmentPath ?? '',
                                      style: context.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold, fontSize: 14),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Gap(10),
                        ],
                      ],
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}

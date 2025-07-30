import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/leaves/presentation/widget/remaining_leaves_progress_bar.dart';

class LeavesHistory extends StatefulWidget {
  const LeavesHistory({super.key});

  @override
  State<LeavesHistory> createState() => _LeavesHistoryState();
}

class _LeavesHistoryState extends State<LeavesHistory> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacing15),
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
            const Gap(AppConstants.spacing20),
            Text(
              'History',
              style: context.textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

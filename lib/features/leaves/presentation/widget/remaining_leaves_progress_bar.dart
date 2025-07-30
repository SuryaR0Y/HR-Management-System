import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/widget/custom_label.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';

class RemainingLeavesProgressBar extends StatelessWidget {
  const RemainingLeavesProgressBar({super.key, required this.totalSteps, required this.currentStep, this.label = '', required this.isRequired});

  final int totalSteps;
  final int currentStep;
  final bool isRequired;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomLabel(label: label, isRequired: isRequired),
        const Gap(AppConstants.spacing5),
        StepProgressIndicator(
          totalSteps: totalSteps,
          currentStep: currentStep,
          size: 14,
          padding: 0,
          roundedEdges: const Radius.circular(10),
          selectedColor: context.colorScheme.primaryFixed,
          unselectedColor: context.colorScheme.secondary,
        ),
      ],
    );
  }
}

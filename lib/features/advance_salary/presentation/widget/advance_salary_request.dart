import 'package:dropdown_textfield/dropdown_textfield.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/constants/list_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_date_picker.dart';
import 'package:hrmware/widget/custom_text_field.dart';
import 'package:hrmware/widget/dropdown_search.dart';

class AdvanceSalaryRequest extends StatefulWidget {
  const AdvanceSalaryRequest({super.key});

  @override
  State<AdvanceSalaryRequest> createState() => _AdvanceSalaryRequestState();
}

class _AdvanceSalaryRequestState extends State<AdvanceSalaryRequest> {
  final _amountController = TextEditingController();
  final _deductionAmountController = TextEditingController();
  final _deductionMonthController = TextEditingController();

  List<DropDownValueModel> get _leavesTypeList =>
      ListConstants.repaymentPlan.map((item) => DropDownValueModel(name: item['type'], value: item['id'])).toList();

  String leavesTypeValue = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Amount',
                    style: context.textTheme.bodySmall?.copyWith(
                      color: ColorPalette.label,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Gap(AppConstants.spacing5),
                  CustomTextField(
                    textEditingController: _amountController,
                    label: '\$ Enter Amount',
                    maxLines: 1,
                    showDisableColor: false,
                    enabled: true,
                  ),
                ],
              ),
              const Gap(AppConstants.spacing20),
              DropdownSearch(
                isRequired: false,
                label: 'Repayment Plan',
                hintText: 'Select Repayment Plan',
                dropDownList: _leavesTypeList,
                onChanged: (value) {
                  leavesTypeValue = value.value;
                },
              ),
              const Gap(AppConstants.spacing20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Deduction Amount (per cycle)',
                    style: context.textTheme.bodySmall?.copyWith(
                      color: ColorPalette.label,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Gap(AppConstants.spacing5),
                  CustomTextField(
                    textEditingController: _deductionAmountController,
                    label: 'e.g. \$ 333.33',
                    maxLines: 1,
                    showDisableColor: false,
                    enabled: true,
                  ),
                ],
              ),
              const Gap(AppConstants.spacing20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'First Deduction Month',
                    style: context.textTheme.bodySmall?.copyWith(
                      color: ColorPalette.label,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Gap(AppConstants.spacing5),
                  CustomDatePicker(
                    textEditingController: _deductionMonthController,
                    label: 'First Deduction Month',
                    isRequired: true,
                  ),
                ],
              ),
              const Gap(AppConstants.spacing20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Reason for Advance',
                    style: context.textTheme.bodySmall?.copyWith(
                      color: ColorPalette.label,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Gap(AppConstants.spacing5),
                  CustomTextField(
                    textEditingController: _amountController,
                    label: 'Please provide a brief reason for your request (e.g., unexpected medical expense)',
                    maxLines: 3,
                    showDisableColor: false,
                    enabled: true,
                  ),
                ],
              ),
              const Gap(AppConstants.spacing30),
              CustomButton(
                isDisabled: false,
                title: 'Submit Request',
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}

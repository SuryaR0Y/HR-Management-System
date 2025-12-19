import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:dropdown_textfield/dropdown_textfield.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/constants/list_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/advance_salary/data/models/advance_request_model.dart';
import 'package:hrmware/features/advance_salary/presentation/blocs/advance_bloc.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_date_picker.dart';
import 'package:hrmware/widget/custom_label.dart';
import 'package:hrmware/widget/custom_text_field.dart';
import 'package:hrmware/widget/dropdown_search.dart';
import 'package:loader_overlay/loader_overlay.dart';

class AdvanceSalaryRequest extends StatefulWidget {
  const AdvanceSalaryRequest({super.key});

  @override
  State<AdvanceSalaryRequest> createState() => _AdvanceSalaryRequestState();
}

class _AdvanceSalaryRequestState extends State<AdvanceSalaryRequest> {
  final _amountController = TextEditingController();
  final _deductionAmountController = TextEditingController();
  final _deductionMonthController = TextEditingController();
  final _disbursementDateController = TextEditingController();
  final _installmentController = TextEditingController();
  final _reasonController = TextEditingController();

  final returnTypeController = SingleValueDropDownController();
  final repaymentPlanController = SingleValueDropDownController();

  List<DropDownValueModel> get _repaymentPlanList =>
      ListConstants.repaymentPlan.map((item) => DropDownValueModel(name: item['type'], value: item['value'])).toList();

  List<DropDownValueModel> get _returnTypeList =>
      ListConstants.returnType.map((item) => DropDownValueModel(name: item['type'], value: item['value'])).toList();

  final GlobalKey<FormState> amountFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> returnTypeFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> repaymentPlanFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> installmentFormKey = GlobalKey<FormState>();

  String returnTypeValue = '';
  String repaymentPlanValue = '';

  String employeeId = '';

  List<int>? receiptFileBytes;
  String? base64String;
  String receiptFileName = '';

  double deductionAmountValue = 0.0;

  late final AdvanceBloc _advanceBloc;

  void _pickFiles() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null && result.files.single.path != null) {
      setState(() {
        File file = File(result.files.single.path!);
        List<int> bytes = file.readAsBytesSync();

        receiptFileBytes = bytes;
        base64String = Helper.encodeFromImageToBase4(receiptFileBytes ?? []);
        receiptFileName = result.files.single.name;
      });

      // ignore: use_build_context_synchronously
      context.showSnackBar('File selected: $receiptFileName');
    } else {
      // ignore: use_build_context_synchronously
      context.showSnackBar('No file selected');
    }
  }

  void _calculateDeductionAmount() {
    final amountText = _amountController.text;
    final installmentText = _installmentController.text;

    if (amountText.isEmpty || installmentText.isEmpty) {
      setState(() {
        deductionAmountValue = 0.0;
        _deductionAmountController.text = deductionAmountValue.toStringAsFixed(2);
      });
      return;
    }

    final amount = double.tryParse(amountText);
    final installments = int.tryParse(installmentText);

    if (amount != null && installments != null && installments > 0) {
      setState(() {
        deductionAmountValue = amount / installments;
        _deductionAmountController.text = deductionAmountValue.toStringAsFixed(2);
      });
    } else {
      setState(() {
        deductionAmountValue = 0.0;
        _deductionAmountController.text = deductionAmountValue.toStringAsFixed(2);
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _advanceBloc = context.read<AdvanceBloc>();
    _advanceBloc.add(const FetchAdvanceEvent(pageKey: 1));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      body: BlocConsumer(
        bloc: _advanceBloc,
        listener: (context, state) {
          if (state is AdvanceLoaded) {
            if (state.items.isNotEmpty) {
              employeeId = state.items.first.employeeId ?? '';
            }
          }

          if (state is AdvanceRequestLoading) {
            context.loaderOverlay.show();
          }

          if (state is AdvanceRequestSuccess) {
            setState(() {
              _amountController.clear();
              _deductionMonthController.clear();
              _disbursementDateController.clear();
              _installmentController.clear();
              _reasonController.clear();
              returnTypeController.clearDropDown();
              repaymentPlanController.clearDropDown();
            });

            context.loaderOverlay.hide();
            context.showSnackBar('Advance requested successfully');
          }

          if (state is AdvanceError) {
            context.loaderOverlay.hide();
            context.showSnackBar(state.message);
          }
        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const CustomLabel(label: 'Amount', isRequired: true),
                      const Gap(AppConstants.spacing5),
                      CustomTextField(
                        textEditingController: _amountController,
                        formKey: amountFormKey,
                        label: '\$ Enter Amount',
                        maxLines: 1,
                        inputType: TextInputType.number,
                        inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d*'))],
                        showDisableColor: false,
                        enabled: true,
                        onChanged: (value) {
                          _calculateDeductionAmount();
                        },
                        validation: (value) {
                          if (_amountController.text.isEmpty) {
                            return 'Please Enter Amount';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                  const Gap(AppConstants.spacing20),
                  DropdownSearch(
                    controller: returnTypeController,
                    formKey: returnTypeFormKey,
                    isRequired: true,
                    label: 'Return Type',
                    hintText: 'Select Return Type',
                    dropDownList: _returnTypeList,
                    onChanged: (value) {
                      setState(() {
                        returnTypeValue = value.value;

                        if (value.value == 'one_time') {
                          repaymentPlanController.dropDownValue = _repaymentPlanList.firstWhere((e) => e.value == 'one_time');
                          repaymentPlanValue = 'one_time';
                        }
                        if (value.value == 'installments') {
                          repaymentPlanController.dropDownValue = _repaymentPlanList.firstWhere((e) => e.value == 'monthly');
                          repaymentPlanValue = 'monthly';
                        }
                      });
                    },
                    validation: (value) {
                      if (value!.isEmpty) {
                        return 'Please enter Return Type';
                      }
                      return null;
                    },
                  ),
                  const Gap(AppConstants.spacing20),
                  DropdownSearch(
                    controller: repaymentPlanController,
                    formKey: repaymentPlanFormKey,
                    isRequired: true,
                    label: 'Repayment Plan',
                    hintText: 'Select Repayment Plan',
                    dropDownList: _repaymentPlanList,
                    onChanged: (value) {
                      setState(() {
                        repaymentPlanValue = value.value;

                        if (value.value == 'one_time') {
                          returnTypeController.dropDownValue = _returnTypeList.firstWhere((e) => e.value == 'one_time');
                          returnTypeValue = 'one_time';
                        }
                        if (value.value == 'monthly') {
                          returnTypeController.dropDownValue = _returnTypeList.firstWhere((e) => e.value == 'installments');
                          returnTypeValue = 'installments';
                        }
                      });
                    },
                    validation: (value) {
                      if (value!.isEmpty) {
                        return 'Please enter Repayment Plan';
                      }
                      return null;
                    },
                  ),
                  const Gap(AppConstants.spacing20),
                  returnTypeValue == 'installments'
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const CustomLabel(label: 'Installments', isRequired: true),
                            const Gap(AppConstants.spacing5),
                            CustomTextField(
                              textEditingController: _installmentController,
                              // formKey: installmentFormKey,
                              label: 'Installments',
                              maxLines: 1,
                              inputType: TextInputType.number,
                              inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d*'))],
                              showDisableColor: false,
                              enabled: true,
                              onChanged: (value) {
                                _calculateDeductionAmount();
                              },
                              validation: (value) {
                                if (_installmentController.text.isEmpty) {
                                  return 'Installment should be atleast 1';
                                }
                                return null;
                              },
                            ),
                          ],
                        )
                      : const SizedBox(),
                  returnTypeValue == 'installments' ? const Gap(AppConstants.spacing20) : const SizedBox(),

                  returnTypeValue == 'installments'
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Deduction Amount (per cycle)',
                              style: context.textTheme.bodySmall?.copyWith(color: ColorPalette.label, fontWeight: FontWeight.bold),
                            ),
                            const Gap(AppConstants.spacing5),
                            CustomTextField(
                              textEditingController: _deductionAmountController,
                              label: 'e.g. \$ 333.33',
                              maxLines: 1,
                              showDisableColor: false,
                              enabled: false,
                            ),
                          ],
                        )
                      : const SizedBox(),
                  returnTypeValue == 'installments' ? const Gap(AppConstants.spacing20) : const SizedBox(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Disbursement Date (Optional)',
                        style: context.textTheme.bodySmall?.copyWith(color: ColorPalette.label, fontWeight: FontWeight.bold),
                      ),
                      const Gap(AppConstants.spacing5),
                      CustomDatePicker(textEditingController: _disbursementDateController, label: 'Disbursement Date', isRequired: true),
                    ],
                  ),
                  const Gap(AppConstants.spacing20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'First Deduction Month (Optional)',
                        style: context.textTheme.bodySmall?.copyWith(color: ColorPalette.label, fontWeight: FontWeight.bold),
                      ),
                      const Gap(AppConstants.spacing5),
                      CustomDatePicker(textEditingController: _deductionMonthController, label: 'First Deduction Month', isRequired: true),
                    ],
                  ),
                  const Gap(AppConstants.spacing20),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Supporting Document (Optional)',
                      style: context.textTheme.bodySmall?.copyWith(color: ColorPalette.label, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const Gap(AppConstants.spacing10),
                  InkWell(
                    onTap: () {
                      _pickFiles();
                    },
                    child: receiptFileName.isEmpty
                        ? DottedBorder(
                            options: const RectDottedBorderOptions(
                              dashPattern: [7, 4],
                              strokeWidth: 1,
                              padding: EdgeInsets.symmetric(vertical: 20),
                              color: ColorPalette.label,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.upload_file, color: ColorPalette.label),
                                const Gap(AppConstants.spacing5),
                                Text('Click to upload', style: context.textTheme.bodyMedium?.copyWith(color: ColorPalette.label)),
                              ],
                            ),
                          )
                        : Padding(
                            padding: const EdgeInsets.symmetric(vertical: AppConstants.spacing10),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(Icons.cloud_upload, color: ColorPalette.primary),
                                const Gap(AppConstants.spacing10),
                                Flexible(
                                  child: Text(receiptFileName, style: context.textTheme.bodySmall?.copyWith(color: ColorPalette.primary)),
                                ),
                              ],
                            ),
                          ),
                  ),
                  const Gap(AppConstants.spacing20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Reason for Advance (Optional)',
                        style: context.textTheme.bodySmall?.copyWith(color: ColorPalette.label, fontWeight: FontWeight.bold),
                      ),
                      const Gap(AppConstants.spacing5),
                      CustomTextField(
                        textEditingController: _reasonController,
                        label: 'Please provide a brief reason for your request (e.g., unexpected medical expense)',
                        maxLines: 3,
                        showDisableColor: false,
                        enabled: true,
                      ),
                    ],
                  ),
                  const Gap(AppConstants.spacing30),
                  CustomButton(
                    title: 'Submit Request',
                    onPressed: () {
                      final amountValidate = amountFormKey.currentState?.validate() ?? false;
                      final returnTypeValidate = returnTypeFormKey.currentState?.validate() ?? false;
                      final repaymentValidate = repaymentPlanFormKey.currentState?.validate() ?? false;

                      if (amountValidate && returnTypeValidate && repaymentValidate) {
                        context.read<AdvanceBloc>().add(
                          AdvanceRequestEvent(
                            AdvanceRequestModel(
                              employeeId: employeeId,
                              amount: double.parse(_amountController.text),
                              returnType: returnTypeValue,
                              repaymentPlan: repaymentPlanValue,
                              installments: _installmentController.text.isNotEmpty ? int.parse(_installmentController.text) : null,
                              disbursementDate: _disbursementDateController.text.isNotEmpty
                                  ? Helper.convertToYYYYMMDD(_disbursementDateController.text)
                                  : null,
                              firstDeductionMonth: _deductionMonthController.text.isNotEmpty
                                  ? Helper.convertToYYYYMM(_deductionMonthController.text)
                                  : null,
                              reason: _reasonController.text.isNotEmpty ? _reasonController.text : null,
                              attachment: base64String!.isNotEmpty ? base64String : null,
                            ),
                          ),
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

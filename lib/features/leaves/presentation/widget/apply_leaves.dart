import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:dropdown_textfield/dropdown_textfield.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/constants/list_constants.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/leaves/data/models/apply_leaves_model.dart';
import 'package:hrmware/features/leaves/domain/entities/leave_type.dart';
import 'package:hrmware/features/leaves/presentation/blocs/leaves_bloc.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_date_picker.dart';
import 'package:hrmware/widget/custom_text_field.dart';
import 'package:hrmware/widget/dropdown_search.dart';
import 'package:intl/intl.dart';

class ApplyLeaves extends StatefulWidget {
  const ApplyLeaves({super.key});

  @override
  State<ApplyLeaves> createState() => _ApplyLeavesState();
}

class _ApplyLeavesState extends State<ApplyLeaves> {
  final _leavesStartDateController = TextEditingController();
  final _leavesEndDateController = TextEditingController();
  final _reasonForLeaveController = TextEditingController();

  final GlobalKey<FormState> _startDateFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _endDateFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _leaveTypeFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _halfDayFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _medicalAppliedFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _reasonForLeaveFormKey = GlobalKey<FormState>();

  late final LeavesBloc _leavesBloc;

  String leavesTypeValue = '';
  int halfDayValue = -1;
  int medicalAppliedValue = -1;

  List<LeaveType> leavesType = [];
  String employeeId = '';

  List<int>? _medicalCertificateBytes;
  String? _base64String;
  String _medicalCertificateName = '';

  List<DropDownValueModel> get _leavesTypeList =>
      leavesType.map((item) => DropDownValueModel(name: item.leaveType ?? '', value: item.leaveTypeId)).toList();

  List<DropDownValueModel> get _yesOrNoList =>
      ListConstants.yesOrNo.map((item) => DropDownValueModel(name: item['type'], value: item['id'])).toList();

  void _submit() {
    if (_leavesStartDateController.text.isNotEmpty &&
        _leavesEndDateController.text.isNotEmpty &&
        halfDayValue > -1 &&
        medicalAppliedValue > -1 &&
        leavesTypeValue.isNotEmpty &&
        _reasonForLeaveController.text.isNotEmpty) {
      context.read<LeavesBloc>().add(ApplyLeavesEvent(ApplyLeavesModel(
          employeeId: employeeId,
          startDate: Helper.convertToYYYYMMDD(_leavesStartDateController.text),
          endDate: Helper.convertToYYYYMMDD(_leavesEndDateController.text),
          leaveType: leavesTypeValue,
          halfDay: halfDayValue,
          medicalCertificateRequired: medicalAppliedValue,
          reason: _reasonForLeaveController.text,
          medicalCertificate: _base64String)));
    } else {
      context.showSnackBar(StringConstants.fillAllFields);
    }
  }

  void _pickFiles() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null && result.files.single.path != null) {
      File file = File(result.files.single.path!);
      List<int> bytes = file.readAsBytesSync();

      setState(() {
        _medicalCertificateBytes = bytes;
        _base64String = Helper.encodeFromImageToBase4(_medicalCertificateBytes ?? []);
        _medicalCertificateName = result.files.single.name;
      });

      // ignore: use_build_context_synchronously
      context.showSnackBar('File selected: $_medicalCertificateName');
    } else {
      // ignore: use_build_context_synchronously
      context.showSnackBar('No file selected');
    }
  }

  @override
  void initState() {
    _leavesBloc = context.read<LeavesBloc>();
    _leavesBloc.add(const FetchLeavesType());

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacing15),
        child: BlocConsumer<LeavesBloc, LeavesState>(listener: (context, state) {
          if (state is ApplyLeavesSuccess) {
            _leavesStartDateController.clear();
            _leavesEndDateController.clear();
            leavesTypeValue = '';
            halfDayValue = -1;
            medicalAppliedValue = -1;
            _reasonForLeaveController.clear();
            context.showSnackBar(StringConstants.leaveApplied);
          }

          if (state is LeavesTypeLoaded) {
            if (state.items.isNotEmpty) {
              leavesType = state.items;
              employeeId = state.items.first.employeeId ?? '';
            } else {
              context.showSnackBar('There are no specified leave types');
            }
          }

          if (state is LeavesError) {
            context.showSnackBar(state.message);
          }
        }, builder: (context, state) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Gap(AppConstants.spacing15),
              Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Flexible(
                    child: CustomDatePicker(
                      textEditingController: _leavesStartDateController,
                      label: StringConstants.leavesStartDate,
                      isRequired: true,
                      formKey: _startDateFormKey,
                      validation: (value) {
                        if (_leavesStartDateController.text.isEmpty) {
                          return StringConstants.enterStartDate;
                        }
                        return null;
                      },
                    ),
                  ),
                  const Gap(AppConstants.spacing15),
                  Flexible(
                    child: CustomDatePicker(
                      textEditingController: _leavesEndDateController,
                      label: StringConstants.leavesEndDate,
                      isRequired: true,
                      formKey: _endDateFormKey,
                      validation: (value) {
                        if (_leavesEndDateController.text.isEmpty) {
                          return StringConstants.enterEndDate;
                        } else if (DateFormat("dd-MM-yyyy")
                            .parse(_leavesEndDateController.text)
                            .isBefore(DateFormat("dd-MM-yyyy").parse(_leavesStartDateController.text))) {
                          return 'End date cannot be greater than Start date';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              const Gap(AppConstants.spacing15),
              DropdownSearch(
                isRequired: false,
                label: StringConstants.leavesType,
                hintText: 'Select Leave Type',
                dropDownList: _leavesTypeList,
                onChanged: (value) {
                  leavesTypeValue = value.value;
                },
                formKey: _leaveTypeFormKey,
                validation: (value) {
                  if (value!.isEmpty) {
                    return StringConstants.emptyField;
                  }
                  return null;
                },
              ),
              const Gap(AppConstants.spacing15),
              DropdownSearch(
                isRequired: false,
                label: StringConstants.halfDay,
                hintText: 'Select Half-day',
                dropDownList: _yesOrNoList,
                onChanged: (value) {
                  halfDayValue = value.value;
                },
                formKey: _halfDayFormKey,
                validation: (value) {
                  if (value!.isEmpty) {
                    return StringConstants.emptyField;
                  }
                  return null;
                },
              ),
              const Gap(AppConstants.spacing15),
              DropdownSearch(
                isRequired: false,
                label: StringConstants.medicalRequired,
                hintText: 'Select Medical Certificate',
                dropDownList: _yesOrNoList,
                onChanged: (value) {
                  setState(() {
                    medicalAppliedValue = value.value;
                  });
                },
                formKey: _medicalAppliedFormKey,
                validation: (value) {
                  if (value!.isEmpty) {
                    return StringConstants.emptyField;
                  }
                  return null;
                },
              ),
              const Gap(AppConstants.spacing15),
              CustomTextField(
                textEditingController: _reasonForLeaveController,
                label: StringConstants.reasonForLeave,
                maxLines: 5,
                showDisableColor: false,
                enabled: true,
                formKey: _reasonForLeaveFormKey,
                validation: (value) {
                  if (_reasonForLeaveController.text.isEmpty) {
                    return StringConstants.reasonForLeave;
                  }
                  return null;
                },
              ),
              const Gap(AppConstants.spacing15),
              medicalAppliedValue == 0
                  ? InkWell(
                      onTap: () {
                        _pickFiles();
                      },
                      child: _medicalCertificateName.isEmpty
                          ? DottedBorder(
                              options: const RectDottedBorderOptions(
                                dashPattern: [5, 1],
                                strokeWidth: 1,
                                padding: EdgeInsets.symmetric(vertical: 14),
                                color: ColorPalette.label,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.upload_file,
                                    color: ColorPalette.label,
                                  ),
                                  const Gap(AppConstants.spacing10),
                                  Text(
                                    'Upload Medical Certificate',
                                    style: context.textTheme.bodyMedium?.copyWith(color: ColorPalette.label),
                                  )
                                ],
                              ))
                          : Padding(
                              padding: const EdgeInsets.symmetric(vertical: AppConstants.spacing10),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(
                                    Icons.cloud_upload,
                                    color: ColorPalette.primary,
                                  ),
                                  const Gap(AppConstants.spacing10),
                                  Flexible(
                                    child: Text(
                                      _medicalCertificateName,
                                      style: context.textTheme.bodySmall?.copyWith(color: ColorPalette.primary),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                    )
                  : const SizedBox(),
              const Gap(AppConstants.spacing20),
              CustomButton(
                isDisabled: false,
                title: 'Submit Request',
                isLoading: state is ApplyLeavesLoading,
                onPressed: () {
                  final startDateValidate = _startDateFormKey.currentState?.validate() ?? false;
                  final endDateValidate = _endDateFormKey.currentState?.validate() ?? false;
                  final leaveTypeValidate = _leaveTypeFormKey.currentState?.validate() ?? false;
                  final halfDayValidate = _halfDayFormKey.currentState?.validate() ?? false;
                  final medicalAppliedValidate = _medicalAppliedFormKey.currentState?.validate() ?? false;
                  final reasonForLeaveValidate = _reasonForLeaveFormKey.currentState?.validate() ?? false;
                  if (startDateValidate &&
                      endDateValidate &&
                      leaveTypeValidate &&
                      halfDayValidate &&
                      medicalAppliedValidate &&
                      reasonForLeaveValidate) {
                    _submit();
                  }
                },
              ),
              const Gap(AppConstants.spacing20),
            ],
          );
        }),
      ),
    );
  }
}

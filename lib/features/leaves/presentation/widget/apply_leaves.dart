import 'package:dropdown_textfield/dropdown_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/list_constants.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/leaves/data/models/apply_leaves_model.dart';
import 'package:hrmware/features/leaves/presentation/blocs/leaves_bloc.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_date_picker.dart';
import 'package:hrmware/widget/custom_text_field.dart';
import 'package:hrmware/widget/dropdown_search.dart';

class ApplyLeaves extends StatefulWidget {
  const ApplyLeaves({super.key});

  @override
  State<ApplyLeaves> createState() => _ApplyLeavesState();
}

class _ApplyLeavesState extends State<ApplyLeaves> {
  final _leavesStartDateController = TextEditingController();
  final _leavesEndDateController = TextEditingController();
  final _reasonForLeaveController = TextEditingController();

  String leavesTypeValue = '';
  int halfDayValue = -1;
  int medicalAppliedValue = -1;

  List<DropDownValueModel> get _leavesTypeList =>
      ListConstants.leavesType.map((item) => DropDownValueModel(name: item['type'], value: item['id'])).toList();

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
          employeeId: '580d928987b35',
          startDate: Helper.convertToYYYYMMDD(_leavesStartDateController.text),
          endDate: Helper.convertToYYYYMMDD(_leavesEndDateController.text),
          leaveType: leavesTypeValue,
          halfDay: halfDayValue,
          medicalCertificateRequired: medicalAppliedValue,
          reason: _reasonForLeaveController.text)));
    } else {
      context.showSnackBar(StringConstants.fillAllFields);
    }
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
        }, builder: (context, state) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Gap(AppConstants.spacing15),
              CustomDatePicker(
                textEditingController: _leavesStartDateController,
                label: StringConstants.leavesStartDate,
                isRequired: true,
              ),
              const Gap(AppConstants.spacing15),
              CustomDatePicker(
                textEditingController: _leavesEndDateController,
                label: StringConstants.leavesEndDate,
                isRequired: true,
              ),
              const Gap(AppConstants.spacing15),
              DropdownSearch(
                isRequired: true,
                label: StringConstants.leavesType,
                dropDownList: _leavesTypeList,
                onChanged: (value) {
                  leavesTypeValue = value.name;
                },
              ),
              const Gap(AppConstants.spacing15),
              DropdownSearch(
                isRequired: true,
                label: StringConstants.halfDay,
                dropDownList: _yesOrNoList,
                onChanged: (value) {
                  halfDayValue = value.value;
                },
              ),
              const Gap(AppConstants.spacing15),
              DropdownSearch(
                isRequired: true,
                label: StringConstants.medicalApplied,
                dropDownList: _yesOrNoList,
                onChanged: (value) {
                  medicalAppliedValue = value.value;
                },
              ),
              const Gap(AppConstants.spacing15),
              CustomTextField(
                textEditingController: _reasonForLeaveController,
                label: StringConstants.reasonForLeave,
                maxLines: 5,
                showDisableColor: false,
                enabled: true,
              ),
              const Gap(AppConstants.spacing15),
              CustomButton(
                isDisabled: false,
                title: StringConstants.submit,
                isLoading: state is ApplyLeavesLoading,
                onPressed: _submit,
              ),
              const Gap(AppConstants.spacing20),
            ],
          );
        }),
      ),
    );
  }
}

import 'package:dropdown_textfield/dropdown_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/list_constants.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/attendance/data/models/eod_task_model.dart';
import 'package:hrmware/features/attendance/presentation/bloc/attendance_bloc.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_text_field.dart';
import 'package:hrmware/widget/custom_time_picker.dart';
import 'package:hrmware/widget/dropdown_search.dart';

class AddTasks extends StatefulWidget {
  final String attendanceId;
  final String organizationId;
  final String employeeId;
  final List<DropDownValueModel> employees;
  const AddTasks({super.key, required this.attendanceId, required this.organizationId, required this.employeeId, required this.employees});

  @override
  State<AddTasks> createState() => _AddTasksState();
}

class _AddTasksState extends State<AddTasks> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _startTimeController = TextEditingController();
  final _endTimeController = TextEditingController();
  String assignedById = '';
  int status = -1;

  final GlobalKey<FormState> _titleFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _assignedByFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _descriptionFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _statusFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _startTimeFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _endTimeFormKey = GlobalKey<FormState>();

  // Map Dropdown Task Status item
  List<DropDownValueModel> get _status => ListConstants.status.map((item) => DropDownValueModel(name: item['type'], value: item['id'])).toList();

  void _save() {
    if (_titleController.text.isNotEmpty &&
        assignedById.isNotEmpty &&
        status > -1 &&
        _startTimeController.text.isNotEmpty &&
        _endTimeController.text.isNotEmpty) {
      context.read<AttendanceBloc>().add(
            SaveEodTaskEvent(
              EodTaskModel(
                eodTaskTitle: _titleController.text,
                eodTaskDesc: _descriptionController.text,
                eodTaskAssignedBy: assignedById,
                eodTaskStatus: status,
                taskStartTime: Helper.convertTo24HourFormat(_startTimeController.text),
                taskEndTime: Helper.convertTo24HourFormat(_endTimeController.text),
                attendanceId: widget.attendanceId,
                organizationId: widget.organizationId,
                employeeId: widget.employeeId,
              ),
            ),
          );
    } else {
      context.showSnackBar(StringConstants.fillAllFields);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacing20),
        child: BlocConsumer<AttendanceBloc, AttendanceState>(listener: (context, state) {
          if (state is SaveEodSuccess) {
            Navigator.of(context).pop();
            context.showSnackBar(StringConstants.taskAdded);
          }
          if (state is AttendanceError) {
            context.showSnackBar(state.message);
          }
        }, builder: (context, state) {
          return Column(
            children: [
              CustomTextField(
                isRequired: true,
                textEditingController: _titleController,
                label: StringConstants.title,
                formKey: _titleFormKey,
                validation: (value) {
                  if (_titleController.text.isEmpty) {
                    return StringConstants.enterTitle;
                  }
                  return null;
                },
              ),
              const Gap(AppConstants.spacing15),
              DropdownSearch(
                isRequired: true,
                formKey: _assignedByFormKey,
                label: StringConstants.assignedBy,
                isSearchEnabled: true,
                dropDownList: widget.employees,
                onChanged: (value) {
                  assignedById = value.value;
                },
                validation: (value) {
                  if (value!.isEmpty) {
                    return StringConstants.emptyField;
                  }
                  return null;
                },
              ),
              const Gap(AppConstants.spacing15),
              CustomTextField(
                textEditingController: _descriptionController,
                label: StringConstants.description,
                maxLines: 5,
                isRequired: true,
                formKey: _descriptionFormKey,
                validation: (value) {
                  if (_descriptionController.text.isEmpty) {
                    return StringConstants.enterDescription;
                  }
                  return null;
                },
              ),
              const Gap(AppConstants.spacing15),
              DropdownSearch(
                isRequired: true,
                label: StringConstants.status,
                dropDownList: _status,
                onChanged: (value) {
                  status = value.value;
                },
                formKey: _statusFormKey,
                validation: (value) {
                  if (value!.isEmpty) {
                    return StringConstants.emptyField;
                  }
                  return null;
                },
              ),
              const Gap(AppConstants.spacing15),
              CustomTimePicker(
                isRequired: true,
                textEditingController: _startTimeController,
                label: StringConstants.startTime,
                formKey: _startTimeFormKey,
                validation: (value) {
                  if (_startTimeController.text.isEmpty) {
                    return StringConstants.enterStartTime;
                  }
                  return null;
                },
              ),
              const Gap(AppConstants.spacing15),
              CustomTimePicker(
                isRequired: true,
                textEditingController: _endTimeController,
                label: StringConstants.endTime,
                formKey: _endTimeFormKey,
                validation: (value) {
                  if (_endTimeController.text.isEmpty) {
                    return StringConstants.enterEndTime;
                  }
                  return null;
                },
              ),
              const Gap(AppConstants.spacing15),
              Padding(
                padding: const EdgeInsets.only(bottom: AppConstants.spacing25),
                child: CustomButton(
                  width: context.width,
                  title: StringConstants.save,
                  isLoading: state is SaveEodLoading,
                  onPressed: () {
                    final titleValidate = _titleFormKey.currentState?.validate() ?? false;
                    final assignedByValidate = _assignedByFormKey.currentState?.validate() ?? false;
                    final descriptionValidate = _descriptionFormKey.currentState?.validate() ?? false;
                    final statusValidate = _statusFormKey.currentState?.validate() ?? false;
                    final startTimeValidate = _startTimeFormKey.currentState?.validate() ?? false;
                    final endTimeValidate = _endTimeFormKey.currentState?.validate() ?? false;

                    if (titleValidate && assignedByValidate && descriptionValidate && statusValidate && startTimeValidate && endTimeValidate) {
                      _save();
                    }
                  },
                ),
              )
            ],
          );
        }),
      ),
    );
  }
}

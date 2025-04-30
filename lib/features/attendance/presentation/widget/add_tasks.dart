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
  const AddTasks(
      {super.key,
      required this.attendanceId,
      required this.organizationId,
      required this.employeeId});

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
  List<DropDownValueModel> _employees = [];

  // Map Dropdown Task Status item
  List<DropDownValueModel> get _status => ListConstants.status
      .map((item) => DropDownValueModel(name: item['type'], value: item['id']))
      .toList();

  void _save() {
    if (_titleController.text.isNotEmpty &&
        _descriptionController.text.isNotEmpty &&
        assignedById.isNotEmpty &&
        status < -1 &&
        _startTimeController.text.isNotEmpty &&
        _endTimeController.text.isEmpty) {
      context.read<AttendanceBloc>().add(
            SaveEodTaskEvent(
              EodTaskModel(
                eodTaskTitle: _titleController.text,
                eodTaskDesc: _descriptionController.text,
                eodTaskAssignedBy: assignedById,
                eodTaskStatus: status,
                taskStartTime:
                    Helper.convertTo24HourFormat(_startTimeController.text),
                taskEndTime:
                    Helper.convertTo24HourFormat(_endTimeController.text),
                attendanceId: widget.attendanceId,
                organizationId: widget.organizationId,
                employeeId: widget.employeeId,
              ),
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacing20),
        child: BlocConsumer<AttendanceBloc, AttendanceState>(
            listener: (context, state) {
          if (state is SaveEodError) {
            Navigator.of(context).pop();
            context.showSnackBar(state.message);
          }
          if (state is SaveEodSuccess) {
            Navigator.of(context).pop();
            context.showSnackBar(StringConstants.taskAdded);
          }
        }, builder: (context, state) {
          if (state is AllUserLoaded) {
            _employees = state.allUsers.entries
                .map((entry) =>
                    DropDownValueModel(name: entry.value, value: entry.key))
                .toList();
          }

          return Column(
            children: [
              CustomTextField(
                textEditingController: _titleController,
                label: StringConstants.title,
              ),
              const Gap(AppConstants.spacing15),
              DropdownSearch(
                label: StringConstants.assignedBy,
                dropDownList: _employees,
                onChanged: (value) {
                  assignedById = value.value;
                },
              ),
              const Gap(AppConstants.spacing15),
              CustomTextField(
                textEditingController: _descriptionController,
                label: StringConstants.description,
                maxLines: 5,
              ),
              const Gap(AppConstants.spacing15),
              DropdownSearch(
                label: StringConstants.status,
                dropDownList: _status,
                onChanged: (value) {
                  status = value.value;
                },
              ),
              const Gap(AppConstants.spacing15),
              CustomTimePicker(
                textEditingController: _startTimeController,
                label: StringConstants.startTime,
              ),
              const Gap(AppConstants.spacing15),
              CustomTimePicker(
                textEditingController: _endTimeController,
                label: StringConstants.endTime,
              ),
              const Gap(AppConstants.spacing15),
              Padding(
                padding: const EdgeInsets.only(bottom: AppConstants.spacing25),
                child: CustomButton(
                  width: context.width,
                  title: StringConstants.save,
                  isLoading: state is SaveEodLoading,
                  onPressed: _save,
                ),
              )
            ],
          );
        }),
      ),
    );
  }
}

import 'package:dropdown_textfield/dropdown_textfield.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/dummy.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_text_field.dart';
import 'package:hrmware/widget/dropdown_search.dart';

class AddTasks extends StatefulWidget {
  const AddTasks({super.key});

  @override
  State<AddTasks> createState() => _AddTasksState();
}

class _AddTasksState extends State<AddTasks> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  // Map Dropdown Employee Items
  List<DropDownValueModel> get _employees => Dummy.employees
      .map((item) => DropDownValueModel(name: item['name'], value: item['id']))
      .toList();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppConstants.spacingLarge),
      child: Column(
        children: [
          CustomTextField(
            textEditingController: _titleController,
            label: StringConstants.title,
            isRequired: true,
          ),
          const Gap(AppConstants.spacingMedium),
          DropdownSearch(
            dropDownList: _employees,
          ),
          const Gap(AppConstants.spacingMedium),
          CustomTextField(
            textEditingController: _descriptionController,
            label: StringConstants.description,
            maxLines: 5,
            isRequired: true,
          ),
          const Gap(AppConstants.spacingMedium),
          CustomButton(
            width: context.width,
            radius: AppConstants.radiusSmall,
            title: StringConstants.save,
            onPressed: () {},
          )
        ],
      ),
    );
  }
}

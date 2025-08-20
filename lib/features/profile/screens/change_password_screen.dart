import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_text_field.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: context.colorScheme.surface,
        title: Text(
          "Change Password",
          style: context.textTheme.headlineSmall!.copyWith(color: context.colorScheme.primary),
        ),
        leading: InkWell(
            onTap: () => context.pop(true),
            child: Icon(
              Icons.arrow_back_sharp,
              color: context.colorScheme.primary,
            )),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.spacing15),
          child: Column(
            children: [
              const Gap(AppConstants.spacing20),
              CustomTextField(
                textEditingController: _currentPasswordController,
                label: StringConstants.currentPassword,
                maxLines: 1,
                showDisableColor: false,
                enabled: true,
              ),
              const Gap(AppConstants.spacing15),
              CustomTextField(
                textEditingController: _newPasswordController,
                label: StringConstants.newPassword,
                maxLines: 1,
                showDisableColor: false,
                enabled: true,
              ),
              const Gap(AppConstants.spacing15),
              CustomTextField(
                textEditingController: _confirmPasswordController,
                label: StringConstants.confirmPassword,
                maxLines: 1,
                showDisableColor: false,
                enabled: true,
              ),
              const Gap(AppConstants.spacing40),
              CustomButton(
                isDisabled: false,
                title: StringConstants.submit,
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}

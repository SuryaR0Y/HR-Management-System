import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/profile/presentation/bloc/profile_bloc.dart';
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

  final GlobalKey<FormState> _currentPasswordFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _newPasswordFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _confirmPasswordFormKey = GlobalKey<FormState>();

  bool isCurrentPasswordVisible = true;
  bool isNewPasswordVisible = true;
  bool isConfirmPasswordVisible = true;

  void _onSubmit() {
    context.read<ProfileBloc>().add(
          ChangePasswordEvent(
            currentPassword: _currentPasswordController.text.trim(),
            newPassword: _newPasswordController.text.trim(),
            confirmPassword: _confirmPasswordController.text.trim(),
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: context.colorScheme.surface,
        title: Text(
          "Change Password",
          style: context.textTheme.headlineSmall!.copyWith(fontSize: 20, color: context.colorScheme.onPrimary, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: InkWell(
            onTap: () => context.pop(true),
            child: Icon(
              Icons.arrow_back_sharp,
              color: context.colorScheme.onPrimary,
            )),
      ),
      body: BlocConsumer<ProfileBloc, ProfileState>(listener: (context, state) {
        if (state is ChangePasswordSuccess) {
          Navigator.of(context).pop();
          context.showSnackBar(StringConstants.passwordChanged);
        }
        if (state is ProfileError) {
          context.showSnackBar(state.message);
        }
      }, builder: (context, state) {
        return Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacing15),
              child: Column(
                children: [
                  Text(
                    "Set New Password",
                    style: context.textTheme.headlineMedium?.copyWith(color: context.colorScheme.onPrimary, fontWeight: FontWeight.bold),
                  ),
                  const Gap(AppConstants.spacing15),
                  Text(
                    'Create a new, strong password. Your password must be at least 8 characters long.',
                    textAlign: TextAlign.center,
                    style: context.textTheme.bodySmall?.copyWith(
                      color: ColorPalette.label,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                      wordSpacing: 2,
                    ),
                  ),
                  const Gap(AppConstants.spacing20),
                  CustomTextField(
                    textEditingController: _currentPasswordController,
                    label: StringConstants.currentPassword,
                    maxLines: 1,
                    showDisableColor: false,
                    enabled: true,
                    isObscureText: isCurrentPasswordVisible,
                    formKey: _currentPasswordFormKey,
                    suffixIcon: GestureDetector(
                        onTap: () {
                          setState(() {
                            isCurrentPasswordVisible = !isCurrentPasswordVisible;
                          });
                        },
                        child: isCurrentPasswordVisible ? const Icon(Icons.remove_red_eye_outlined) : const Icon(Icons.cancel_outlined)),
                    validation: (value) {
                      if (_currentPasswordController.text.isEmpty) {
                        return StringConstants.emptyField;
                      }
                      return null;
                    },
                  ),
                  const Gap(AppConstants.spacing15),
                  CustomTextField(
                    textEditingController: _newPasswordController,
                    label: StringConstants.newPassword,
                    maxLines: 1,
                    showDisableColor: false,
                    enabled: true,
                    isObscureText: isNewPasswordVisible,
                    formKey: _newPasswordFormKey,
                    suffixIcon: GestureDetector(
                        onTap: () {
                          setState(() {
                            isNewPasswordVisible = !isNewPasswordVisible;
                          });
                        },
                        child: isNewPasswordVisible ? const Icon(Icons.remove_red_eye_outlined) : const Icon(Icons.cancel_outlined)),
                    validation: (value) {
                      if (_newPasswordController.text.isEmpty) {
                        return StringConstants.emptyField;
                      }
                      return null;
                    },
                  ),
                  const Gap(AppConstants.spacing15),
                  CustomTextField(
                    textEditingController: _confirmPasswordController,
                    label: StringConstants.confirmPassword,
                    maxLines: 1,
                    showDisableColor: false,
                    enabled: true,
                    isObscureText: isConfirmPasswordVisible,
                    formKey: _confirmPasswordFormKey,
                    suffixIcon: GestureDetector(
                        onTap: () {
                          setState(() {
                            isConfirmPasswordVisible = !isConfirmPasswordVisible;
                          });
                        },
                        child: isConfirmPasswordVisible ? const Icon(Icons.remove_red_eye_outlined) : const Icon(Icons.cancel_outlined)),
                    validation: (value) {
                      if (_confirmPasswordController.text.isEmpty) {
                        return StringConstants.emptyField;
                      } else if (_confirmPasswordController.text != _newPasswordController.text) {
                        return StringConstants.passwordNotMatched;
                      }
                      return null;
                    },
                  ),
                  const Gap(AppConstants.spacing40),
                  CustomButton(
                    isDisabled: false,
                    title: 'Save New Password',
                    onPressed: () {
                      final currentPasswordValidate = _currentPasswordFormKey.currentState?.validate() ?? false;
                      final newPasswordValidate = _newPasswordFormKey.currentState?.validate() ?? false;
                      final confirmPasswordValidate = _confirmPasswordFormKey.currentState?.validate() ?? false;

                      if (currentPasswordValidate && newPasswordValidate && confirmPasswordValidate) {
                        _onSubmit();
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}

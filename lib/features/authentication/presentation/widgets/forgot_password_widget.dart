import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_text_field.dart';

class ForgotPasswordWidget extends StatefulWidget {
  final String email;
  const ForgotPasswordWidget({super.key, this.email = ''});

  @override
  State<ForgotPasswordWidget> createState() => _ForgotPasswordWidgetState();
}

class _ForgotPasswordWidgetState extends State<ForgotPasswordWidget> {
  late TextEditingController _emailController;

  final GlobalKey<FormState> _forgotPasswordFormKey = GlobalKey<FormState>();

  @override
  void initState() {
    _emailController = TextEditingController(text: widget.email);
    super.initState();
  }

  @override
  void dispose() {
    _emailController.clear();
    super.dispose();
  }

  void _onSubmit() {
    context.read<AuthBloc>().add(
          ForgotPasswordEvent(
            email: _emailController.text.trim(),
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacing15),
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthError) {
            context.showSnackBar(state.message);
          }
        },
        builder: (context, state) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Gap(AppConstants.spacing30),
              CustomTextField(
                textEditingController: _emailController,
                label: StringConstants.emailOrUsername,
                formKey: _forgotPasswordFormKey,
                maxLines: 1,
                validation: (value) {
                  if (_emailController.text.isEmpty) {
                    return StringConstants.enterEmailId;
                  }
                  return null;
                },
              ),
              if (state is ForgotPasswordSuccess) const Text("Check Your Mail"),
              if (state is AuthError) Text(state.message),
              const Gap(AppConstants.spacing30),
              CustomButton(
                  isLoading: state is AuthLoading,
                  title: StringConstants.submit,
                  onPressed: () {
                    final forgotPasswordValidate = _forgotPasswordFormKey.currentState?.validate() ?? false;
                    if (forgotPasswordValidate) {
                      _onSubmit();
                    }
                  }),
              const Gap(AppConstants.spacing20),
            ],
          );
        },
      ),
    );
  }
}

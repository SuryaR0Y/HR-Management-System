import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/core/constants/app_constants.dart';

import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/config/routes/app_route.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:hrmware/features/authentication/presentation/pages/forgot_password_screen.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_text_field.dart';

class LoginFormWidget extends StatefulWidget {
  const LoginFormWidget({super.key});

  @override
  State<LoginFormWidget> createState() => _LoginFormWidgetState();
}

class _LoginFormWidgetState extends State<LoginFormWidget> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool isPasswordVisible = true;

  final GlobalKey<FormState> _emailFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _passwordFormKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.clear();
    _passwordController.clear();
    super.dispose();
  }

  void _onLogIn() async {
    final deviceToken = Helper.getDeviceId();

    context.read<AuthBloc>().add(
      LoginEvent(email: _emailController.text.trim(), password: _passwordController.text.trim(), deviceToken: await deviceToken),
    );
  }

  void _onForgotPassword() {
    // UI for forgot password section
    // Helper.showBottomModal(
    //   context,
    //   ForgotPasswordWidget(email: _emailController.text),
    // );

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) {
          return ForgotPasswordScreen(email: _emailController.text);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is Authenticated) {
          GoRouter.of(context).go(AppRoute.root);
        }

        if (state is AuthError) {
          context.showSnackBar(state.message);
        }
      },
      builder: (context, state) {
        return Container(
          color: context.colorScheme.surface,
          child: Container(
            decoration: BoxDecoration(
              color: context.colorScheme.surface,
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(AppConstants.radius50)),
            ),
            child: Column(
              children: [
                const Gap(AppConstants.spacing40),
                //Email
                CustomTextField(
                  textEditingController: _emailController,
                  label: StringConstants.emailOrUsername,
                  formKey: _emailFormKey,
                  maxLines: 1,
                  validation: (value) {
                    if (_emailController.text.isEmpty) {
                      return StringConstants.enterEmailId;
                    }
                    return null;
                  },
                ),
                const Gap(AppConstants.spacing20),
                //Password
                CustomTextField(
                  textEditingController: _passwordController,
                  isObscureText: isPasswordVisible,
                  formKey: _passwordFormKey,
                  validation: (value) {
                    if (_passwordController.text.isEmpty) {
                      return StringConstants.enterPassword;
                    }
                    return null;
                  },
                  suffixIcon: GestureDetector(
                    onTap: () {
                      setState(() {
                        isPasswordVisible = !isPasswordVisible;
                      });
                    },
                    child: isPasswordVisible ? const Icon(Icons.remove_red_eye_outlined) : const Icon(Icons.cancel_outlined),
                  ),
                  label: StringConstants.password,
                  maxLines: 1,
                ),
                const Gap(AppConstants.spacing20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    InkWell(
                      onTap: _onForgotPassword,
                      child: Text(
                        "${StringConstants.forgot} ${StringConstants.password}?",
                        style: context.textTheme.labelMedium?.copyWith(color: context.colorScheme.primary, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                const Gap(AppConstants.spacing30),
                CustomButton(
                  isLoading: state is AuthLoading,
                  title: StringConstants.login,
                  onPressed: () {
                    final emailValidate = _emailFormKey.currentState?.validate() ?? false;
                    final passwordValidate = _passwordFormKey.currentState?.validate() ?? false;
                    if (emailValidate && passwordValidate) {
                      _onLogIn();
                    }
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

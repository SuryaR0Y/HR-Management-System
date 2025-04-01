import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/core/constants/app_constants.dart';

import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/routes/app_route.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/validator/validator.dart';
import 'package:hrmware/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_check_box.dart';
import 'package:hrmware/widget/custom_text_field.dart';

class LoginFormWidget extends StatefulWidget {
  const LoginFormWidget({super.key});

  @override
  State<LoginFormWidget> createState() => _LoginFormWidgetState();
}

class _LoginFormWidgetState extends State<LoginFormWidget> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.clear();
    _passwordController.clear();
    super.dispose();
  }

  void _onLogIn() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
            LoginEvent(
              email: _emailController.text.trim(),
              password: _passwordController.text.trim(),
            ),
          );
    }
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
          color: context.colorScheme.primary,
          child: Container(
            padding:
                const EdgeInsets.symmetric(horizontal: AppConstants.radius10),
            decoration: BoxDecoration(
              color: context.colorScheme.onPrimary,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(AppConstants.radius50),
              ),
            ),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  const Gap(AppConstants.spacing40),
                  //Email
                  CustomTextField(
                    textEditingController: _emailController,
                    label: StringConstants.email,
                    maxLines: 1,
                    validator: Validators.validateEmail,
                  ),
                  const Gap(AppConstants.spacing20),
                  CustomTextField(
                    textEditingController: _passwordController,
                    obscureText: true,
                    label: StringConstants.password,
                    maxLines: 1,
                    validator: Validators.validatePassword,
                  ),
                  const Gap(AppConstants.spacing20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const CustomCheckBox(isRemember: false),
                      Text(
                        "${StringConstants.forgot} ${StringConstants.password}?",
                        style: context.textTheme.labelMedium
                            ?.copyWith(color: Colors.blue),
                      ),
                    ],
                  ),
                  const Gap(AppConstants.spacing40),
                  CustomButton(
                      isLoading: state is AuthLoading,
                      width: double.infinity,
                      title: StringConstants.login,
                      onPressed: _onLogIn),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

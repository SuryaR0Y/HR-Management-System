import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:hrmware/features/authentication/presentation/pages/password_recovery_screen.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_text_field.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key, this.email = ''});

  final String email;

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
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
    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: context.colorScheme.surface,
        leading: BackButton(
          color: context.colorScheme.onPrimary,
        ),
      ),
      body: Center(
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Column(
                children: [
                  Text(
                    "${StringConstants.forgot} ${StringConstants.password}",
                    style: context.textTheme.headlineMedium?.copyWith(color: context.colorScheme.onPrimary, fontWeight: FontWeight.bold),
                  ),
                  const Gap(AppConstants.spacing15),
                  Text(
                    'Enter the email address associated with your account and we\'ll send you a link to reset your password.',
                    textAlign: TextAlign.center,
                    style: context.textTheme.bodySmall?.copyWith(
                      color: ColorPalette.label,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                      wordSpacing: 2,
                    ),
                  ),
                  Padding(
                      padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacing15),
                      child: BlocConsumer<AuthBloc, AuthState>(listener: (context, state) {
                        if (state is AuthError) {
                          context.showSnackBar(state.message);
                        }
                        if (state is ForgotPasswordSuccess) {
                          Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) {
                              return const PasswordRecoveryScreen();
                            },
                          ));
                        }
                      }, builder: (context, state) {
                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Gap(AppConstants.spacing30),
                            CustomTextField(
                              textEditingController: _emailController,
                              label: StringConstants.emailOrUsername,
                              formKey: _forgotPasswordFormKey,
                              showDisableColor: true,
                              maxLines: 1,
                              validation: (value) {
                                if (_emailController.text.isEmpty) {
                                  return StringConstants.enterEmailId;
                                }
                                return null;
                              },
                            ),
                            const Gap(AppConstants.spacing30),
                            CustomButton(
                                isLoading: state is AuthLoading,
                                title: 'Send Reset Link',
                                onPressed: () {
                                  final forgotPasswordValidate = _forgotPasswordFormKey.currentState?.validate() ?? false;
                                  if (forgotPasswordValidate) {
                                    _onSubmit();
                                  }
                                }),
                            const Gap(AppConstants.spacing20),
                          ],
                        );
                      }))
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

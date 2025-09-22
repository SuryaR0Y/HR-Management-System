import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/authentication/presentation/pages/login_screen.dart';
import 'package:hrmware/widget/custom_button.dart';

class PasswordRecoveryScreen extends StatelessWidget {
  const PasswordRecoveryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      body: Center(
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                children: [
                  CircleAvatar(
                    backgroundColor: ColorPalette.iconContainer,
                    radius: 30,
                    child: Icon(
                      Icons.email_outlined,
                      size: 30,
                      color: context.colorScheme.primary,
                    ),
                  ),
                  const Gap(AppConstants.spacing20),
                  Text(
                    "Check your mail",
                    style: context.textTheme.headlineMedium?.copyWith(color: context.colorScheme.onPrimary, fontWeight: FontWeight.bold),
                  ),
                  const Gap(AppConstants.spacing15),
                  Text(
                    'We\'ve sent a password reset link to your email address. Please check your inbox and spam folder, then follow the instructions to create a new password.',
                    textAlign: TextAlign.center,
                    style: context.textTheme.bodySmall?.copyWith(
                      color: ColorPalette.label,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                      wordSpacing: 2,
                    ),
                  ),
                  const Gap(AppConstants.spacing20),
                  CustomButton(
                      title: 'Back to Login',
                      onPressed: () {
                        Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) {
                            return const LoginScreen();
                          },
                        ));
                      }),
                  const Gap(AppConstants.spacing20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

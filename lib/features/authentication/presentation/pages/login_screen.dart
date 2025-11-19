import 'package:flutter/material.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/authentication/presentation/widgets/app_logo_widget.dart';
import 'package:hrmware/features/authentication/presentation/widgets/login_form_widget.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: context.colorScheme.surface,
        body: const Center(
          child: SingleChildScrollView(
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: Column(
                  children: [
                    AppLogoWidget(),
                    LoginFormWidget(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

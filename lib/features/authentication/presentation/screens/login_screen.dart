import 'package:flutter/material.dart';
import 'package:hrmware/features/authentication/presentation/widgets/app_logo_widget.dart';
import 'package:hrmware/features/authentication/presentation/widgets/login_form_widget.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            children: [
              AppLogoWidget(),
              LoginFormWidget(),
            ],
          ),
        ),
      ),
    );
  }
}

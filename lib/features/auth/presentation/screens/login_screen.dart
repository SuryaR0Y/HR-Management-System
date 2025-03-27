import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/features/auth/presentation/widgets/app_logo_widget.dart';
import 'package:hrmware/features/auth/presentation/widgets/login_form_widget.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: ColorPalette.appBlue,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: const Scaffold(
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
      ),
    );
  }
}

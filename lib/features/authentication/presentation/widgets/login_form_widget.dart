import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/app_text_style.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/routes/app_route.dart';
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

  @override
  Widget build(BuildContext context) {
    return Container(
      color: ColorPalette.appBlack,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: AppConstants.radius10),
        decoration: const BoxDecoration(
          color: ColorPalette.appWhite,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(AppConstants.radius50),
          ),
        ),
        child: Column(
          children: [
            const Gap(AppConstants.spacing40),
            //Email
            CustomTextField(
              textEditingController: _emailController,
              label: StringConstants.email,
              maxLines: 1,
            ),
            const Gap(AppConstants.spacing20),
            CustomTextField(
              textEditingController: _passwordController,
              obscureText: true,
              label: StringConstants.password,
              maxLines: 1,
            ),
            const Gap(AppConstants.spacing10),
            Row(
              children: [
                const CustomCheckBox(isRemember: false),
                const Spacer(),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "${StringConstants.forgot} ${StringConstants.password}?",
                    style: AppTextStyle.blueText,
                  ),
                ),
              ],
            ),
            const Gap(AppConstants.spacing40),
            CustomButton(
              width: double.infinity,
              title: StringConstants.login,
              onPressed: () {
                GoRouter.of(context).go(AppRoute.root);
              },
            ),
          ],
        ),
      ),
    );
  }
}

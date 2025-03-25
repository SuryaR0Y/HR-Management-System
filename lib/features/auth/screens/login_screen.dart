import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_text_field.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({Key? key}) : super(key: key);

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isRememberMe = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
     
      body: SingleChildScrollView( 
        child: Column(
          children: [
            Container(
              color: Colors.white,
              child: Container(
                width: double.infinity,
                height: MediaQuery.of(context).size.height * 0.4, 
                decoration: const BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(60),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Center(
                      child: SvgPicture.asset(
                        'assets/images/hrmware-logo.svg',
                        width: MediaQuery.of(context).size.width * 0.4, 
                        height: MediaQuery.of(context).size.width * 0.4, 
                      ),
                    ),
                    const Text(
                      "HRMware",
                      style: TextStyle(fontSize: 30, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
            ),
            
            Container(
              color: Colors.black,
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(60),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(AppConstants.spacingSmall),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: MediaQuery.of(context).size.height * 0.05, 
                          horizontal: AppConstants.spacingSmall,
                        ),
                        child: CustomTextField(
                          textEditingController: _emailController,
                          label: StringConstants.email,
                          maxLines: 1,
                        ),
                      ),
                      const Gap(AppConstants.spacingMedium),
              
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppConstants.spacingSmall,
                        ),
                        child: CustomTextField(
                          textEditingController: _passwordController,
                          label: StringConstants.password,
                          maxLines: 1,
                        ),
                      ),
                      const Gap(AppConstants.spacingExtraSmall),
              
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppConstants.spacingSmall,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Checkbox(
                                  value: _isRememberMe,
                                  onChanged: (value) {
                                    setState(() {
                                      _isRememberMe = value ?? false;
                                    });
                                  },
                                  side: const BorderSide(color: Colors.black, width: 2),
                                  activeColor: Colors.transparent,
                                ),
                                const Text(
                                  "Remember me",
                                  style: TextStyle(color: Colors.black),
                                ),
                              ],
                            ),
                            TextButton(
                              onPressed: () {},
                              child: const Text(
                                "Forgot Password ?",
                                style: TextStyle(color: Colors.blue),
                              ),
                            ),
                          ],
                        ),
                      ),
              
                      const Gap(AppConstants.spacingMedium),
              
                      Padding(
                        padding: const EdgeInsets.only(
                          left: AppConstants.spacingSmall,
                          right: AppConstants.spacingSmall,
                          top: AppConstants.spacingHuge
                        ),
                        child: CustomButton(
                          width: double.infinity,
                          radius: AppConstants.radiusSmall,
                          title: StringConstants.submit,
                          color: context.colorScheme.secondary,
                          onPressed: () {
                            GoRouter.of(context).go("/login");
                          },
                        ),
                      ),
              
                      const Gap(AppConstants.spacingHuge),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

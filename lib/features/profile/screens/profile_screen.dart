import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/config/routes/app_route.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/list_constants.dart';
import 'package:hrmware/core/token_manager/token_manager.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/dashboard/presentation/blocs/user_info/user_info_bloc.dart';
import 'package:hrmware/widget/custom_badges.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_circular_avatar.dart';
import 'package:hrmware/widget/loader.dart';
import 'package:hrmware/widget/quick_access.dart';

class ProfileScreen extends StatelessWidget {
  final tokenManager = TokenManager();

  ProfileScreen({super.key});

  Widget _buildUserDetailsView(List<String> list, BuildContext ctx) {
    return Expanded(
      child: Wrap(
        spacing: 5,
        runSpacing: 5,
        children: [
          ...list.map((item) => CustomBadges(
                title: item,
                titleSize: 8,
                backGroundColor: ctx.colorScheme.primary,
                isItalic: true,
              )),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: context.colorScheme.surface,
        title: Text(
          "Profile",
          style: context.textTheme.headlineSmall!.copyWith(color: context.colorScheme.primary),
        ),
        leading: InkWell(
            onTap: () => context.pop(true),
            child: Icon(
              Icons.arrow_back_sharp,
              color: context.colorScheme.primary,
            )),
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: SingleChildScrollView(
          child: BlocConsumer<UserInfoBloc, UserInfoState>(
            listener: (context, state) {
              if (state is UserInfoError) {
                context.showSnackBar(state.message);
              }
            },
            builder: (context, state) {
              if (state is UserInfoLoading) {
                return const Loader();
              } else if (state is UserInfoLoaded) {
                final List<String> profileDetails = [
                  state.userInfo.employeeId.toString(),
                  state.userInfo.designation.toString(),
                  state.userInfo.departments.toString(),
                  state.userInfo.email.toString(),
                ];
                return Column(
                  children: [
                    Column(
                      children: [
                        const Gap(AppConstants.size10),
                        Container(
                          decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: context.colorScheme.primaryFixed, width: 3)),
                          child: CustomCircularAvatar(
                            url: state.userInfo.profileImage,
                            name: state.userInfo.name,
                            size: context.height * .18,
                          ),
                        ),
                        const Gap(AppConstants.size10),
                        Column(
                          children: [
                            Text(
                              state.userInfo.name,
                              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: context.colorScheme.primary),
                            ),
                            const Gap(AppConstants.size30),
                            IntrinsicHeight(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildUserDetailsView(profileDetails, context),
                                  // VerticalDivider(thickness: 2, color: context.colorScheme.secondary),
                                  // _buildUserDetailsView(state.userInfo.skillsList, context),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Gap(30),
                    ...ListConstants.profileOptions.map((item) => QuickAccess(title: item)),
                    const Gap(40),
                    CustomButton(
                      color: context.colorScheme.error,
                      onPressed: () async {
                        await tokenManager.deleteToken();
                        router.refresh();
                      },
                      title: "Log Out",
                    ),
                    const Gap(20),
                  ],
                );
              }
              return Column(
                children: [
                  const Gap(20),
                  CustomButton(
                    color: context.colorScheme.error,
                    onPressed: () async {
                      await tokenManager.deleteToken();
                      router.refresh();
                    },
                    title: "Log Out",
                  ),
                  const Gap(20),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

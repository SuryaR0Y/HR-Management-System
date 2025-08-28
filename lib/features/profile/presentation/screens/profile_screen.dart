import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/config/routes/app_route.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/list_constants.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/token_manager/token_manager.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/dashboard/presentation/blocs/user_info/user_info_bloc.dart';
import 'package:hrmware/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:hrmware/features/profile/presentation/widgets/information_badge.dart';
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
        spacing: 4,
        runSpacing: 8,
        children: [
          ...list.map((item) => InformationBadge(
                title: item,
                titleSize: 10,
                isBold: true,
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
                  'ID - ${state.userInfo.employeeId.toString()}',
                  'Designation - ${state.userInfo.designation.toString()}',
                  'Department - ${state.userInfo.departments.toString()}',
                  'Mail - ${state.userInfo.email.toString()}',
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
                            const Gap(AppConstants.spacing20),
                            IntrinsicHeight(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildUserDetailsView(profileDetails, context),
                                  const Gap(AppConstants.spacing15),
                                  Text(
                                    'Skills',
                                    style: context.textTheme.titleLarge,
                                  ),
                                  const Gap(AppConstants.spacing10),
                                  _buildUserDetailsView(state.userInfo.skillsList, context),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    ...ListConstants.profileOptions.map((item) => QuickAccess(
                          title: item['title'],
                          actionIcon: item['icon'],
                          onTap: () {
                            if (item['index'] == 0) {
                              try {
                                context.read<ProfileBloc>().add(GetHrSupportEvent());
                                context.showSnackBar(StringConstants.hrSupportRequest);
                              } catch (e) {
                                context.showSnackBar(StringConstants.hrSupportRequestFailed);
                              }
                            } else if (item['index'] == 1) {
                              context.push(AppRoute.changePassword);
                            }
                          },
                        )),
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
                  Center(
                    child: SizedBox(
                      height: context.height * .80,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            StringConstants.wentWrong,
                            style: context.textTheme.titleLarge!.copyWith(fontWeight: FontWeight.w500),
                          ),
                          const Gap(AppConstants.spacing15),
                          Text(
                            StringConstants.unknownError,
                            style: context.textTheme.bodyMedium,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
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

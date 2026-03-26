import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/config/routes/app_route.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/constants/list_constants.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/token_manager/token_manager.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:hrmware/features/dashboard/presentation/blocs/user_info/user_info_bloc.dart';
import 'package:hrmware/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:hrmware/features/profile/presentation/screens/profile_edit_screen.dart';
import 'package:hrmware/features/profile/presentation/widgets/information_badge.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_circular_avatar.dart';
import 'package:hrmware/widget/loader.dart';
import 'package:hrmware/widget/quick_access.dart';

class ProfileScreen extends StatelessWidget {
  final tokenManager = TokenManager();

  ProfileScreen({super.key});

  late final AuthBloc _authBloc;
  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  static const String _deviceKey = 'device_token';

  // ignore: unused_element
  Widget _buildUserDetailsView(List<String> list, BuildContext ctx) {
    return Expanded(
      child: Wrap(
        spacing: 4,
        runSpacing: 8,
        children: [...list.map((item) => InformationBadge(title: item, titleSize: 10, isBold: true, isItalic: true))],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: context.colorScheme.surface,
        title: Text(
          "Profile",
          style: context.textTheme.headlineSmall!.copyWith(fontSize: 20, color: context.colorScheme.onPrimary, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: InkWell(
          onTap: () => context.pop(true),
          child: Icon(Icons.arrow_back_sharp, color: context.colorScheme.onPrimary),
        ),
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
                return const Padding(padding: EdgeInsetsGeometry.only(top: 280), child: Loader());
              } else if (state is UserInfoLoaded) {
                return Column(
                  children: [
                    Column(
                      children: [
                        const Gap(AppConstants.size10),
                        CustomCircularAvatar(url: state.userInfo.profileImage, name: state.userInfo.name),
                        const Gap(AppConstants.spacing15),
                        Column(
                          children: [
                            Text(
                              state.userInfo.name,
                              style: context.textTheme.headlineSmall!.copyWith(
                                fontSize: 24,
                                color: context.colorScheme.onPrimary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Gap(AppConstants.spacing5),
                            IntrinsicHeight(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    'Employee ID: ${state.userInfo.employeeId.toString()}',
                                    style: context.textTheme.labelMedium?.copyWith(color: ColorPalette.label),
                                  ),
                                  const Gap(AppConstants.spacing5),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        '${state.userInfo.departments.toString()} Department | ',
                                        style: context.textTheme.labelMedium?.copyWith(color: ColorPalette.label),
                                      ),
                                      Text(
                                        state.userInfo.designation.toString(),
                                        style: context.textTheme.labelMedium?.copyWith(color: ColorPalette.label),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Gap(AppConstants.spacing30),
                    ...ListConstants.profileOptions.map((item) {
                      return QuickAccess(
                        title: item['title'],
                        actionIcon: item['icon'],
                        onTap: () async {
                          if (item['index'] == 0) {
                            final result = await Navigator.of(context).push<bool>(
                              MaterialPageRoute(
                                builder: (context) {
                                  return ProfileEditScreen(
                                    userName: '${state.userInfo.firstName} ${state.userInfo.lastName}',
                                    email: state.userInfo.email ?? '',
                                  );
                                },
                              ),
                            );

                            if (result == true) {
                              // ignore: use_build_context_synchronously
                              context.read<UserInfoBloc>().add(FetchUserInfoEvent());
                            }
                          } else if (item['index'] == 1) {
                            context.push(AppRoute.documents);
                          } else if (item['index'] == 2) {
                            try {
                              context.read<ProfileBloc>().add(GetHrSupportEvent());
                              context.showSnackBar(StringConstants.hrSupportRequest);
                            } catch (e) {
                              context.showSnackBar(StringConstants.hrSupportRequestFailed);
                            }
                          } else if (item['index'] == 3) {
                            context.push(AppRoute.changePassword);
                          } else if (item['index'] == 4) {
                            final deviceToken = await _storage.read(key: _deviceKey);

                            // ignore: use_build_context_synchronously
                            _authBloc = context.read<AuthBloc>();
                            _authBloc.add(LogoutEvent(deviceToken: deviceToken ?? ''));
                          }
                        },
                      );
                    }),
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
                          Text(StringConstants.somethingWentWrong, style: context.textTheme.titleLarge!.copyWith(fontWeight: FontWeight.w500)),
                          const Gap(AppConstants.spacing15),
                          Text(StringConstants.unknownError, style: context.textTheme.bodyMedium, textAlign: TextAlign.center),
                        ],
                      ),
                    ),
                  ),
                  CustomButton(
                    color: context.colorScheme.error,
                    onPressed: () async {
                      final deviceToken = await _storage.read(key: _deviceKey);

                      // ignore: use_build_context_synchronously
                      _authBloc = context.read<AuthBloc>();
                      _authBloc.add(LogoutEvent(deviceToken: deviceToken ?? ''));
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

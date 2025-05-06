import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/config/routes/app_route.dart';
import 'package:hrmware/core/constants/dummy.dart';
import 'package:hrmware/core/constants/list_constants.dart';
import 'package:hrmware/core/token_manager/token_manager.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/widget/custom_badges.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_circular_avatar.dart';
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
                backGroundColor: ctx.colorScheme.secondary,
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
          style: context.textTheme.headlineSmall!
              .copyWith(color: context.colorScheme.primary),
        ),
        leading: InkWell(
            onTap: () => context.pop(true),
            child: const Icon(Icons.arrow_back_sharp)),
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: context.colorScheme.secondary, width: 4)),
                    child: const CustomCircularAvatar(radius: 50),
                  ),
                  const Gap(10),
                  Text(
                    "Suva Giri",
                    style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: context.colorScheme.secondary),
                  ),
                  const Gap(10),
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildUserDetailsView(Dummy.profileDetails, context),
                        VerticalDivider(
                            thickness: 2, color: context.colorScheme.secondary),
                        _buildUserDetailsView(Dummy.userSkills, context),
                      ],
                    ),
                  ),
                ],
              ),
              const Gap(20),
              ...ListConstants.profileOptions
                  .map((item) => QuickAccess(title: item)),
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
          ),
        ),
      ),
    );
  }
}

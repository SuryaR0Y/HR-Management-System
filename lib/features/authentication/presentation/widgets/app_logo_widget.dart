import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/assets_path.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';

class AppLogoWidget extends StatelessWidget {
  const AppLogoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.colorScheme.onPrimary,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: context.colorScheme.primary,
          borderRadius: const BorderRadius.only(
            bottomRight: Radius.circular(AppConstants.radius50),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(AssetsPath.appLogo,
                width: context.width * 0.4, height: context.height * 0.25),
            Text(
              StringConstants.hrmware,
              style: context.textTheme.headlineMedium
                  ?.copyWith(color: context.colorScheme.onPrimary),
            ),
            const Gap(AppConstants.spacing20),
          ],
        ),
      ),
    );
  }
}

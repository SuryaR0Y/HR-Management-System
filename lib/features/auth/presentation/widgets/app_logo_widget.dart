import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/app_text_style.dart';
import 'package:hrmware/core/constants/assets_path.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';

class AppLogoWidget extends StatelessWidget {
  const AppLogoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: ColorPalette.appWhite,
      child: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          color: ColorPalette.appBlack,
          borderRadius: BorderRadius.only(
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
              style: AppTextStyle.logoText,
            ),
            const Gap(AppConstants.spacing20),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/assets_path.dart';
import 'package:hrmware/core/utils/extensions.dart';

class ComingSoonPage extends StatelessWidget {
  const ComingSoonPage({super.key, this.isBack = false});

  final bool isBack;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          padding: const EdgeInsets.all(AppConstants.spacing15),
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              isBack
                  ? GestureDetector(
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                      child: Container(
                        alignment: Alignment.topLeft,
                        child: const Icon(
                          Icons.arrow_back,
                          size: 30,
                        ),
                      ))
                  : const SizedBox(),
              SvgPicture.asset(AssetsPath.coding, height: context.height * 0.60),
              const Gap(AppConstants.spacing10),
              Text("This feature is coming soon!",
                  style: context.textTheme.titleLarge!.copyWith(fontWeight: FontWeight.bold, color: context.colorScheme.primaryFixed)),
              const Gap(AppConstants.spacing10),
              Text(
                "Meanwhile, you can access it on our web version for the full experience. Thank you for your patience!",
                style: context.textTheme.labelSmall,
                textAlign: TextAlign.center,
              )
            ],
          ),
        ),
      ),
    );
  }
}

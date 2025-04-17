import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';

class ContainerTitle extends StatelessWidget {
  const ContainerTitle({
    super.key,
    this.iconName,
    this.title,
    required this.child,
    this.showIcon = true,
    this.actionWidget,
  });

  final IconData? iconName;
  final String? title;
  final Widget child;
  final bool showIcon;
  final Widget? actionWidget;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: context.colorScheme.primaryContainer,
        borderRadius: const BorderRadius.all(
          Radius.circular(AppConstants.spacing10),
        ),
      ),
      child: Column(children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  showIcon
                      ? Icon(
                          iconName,
                          size: AppConstants.size24,
                          color: context.colorScheme.onPrimary,
                        )
                      : Container(),
                  const Gap(5),
                  Text(
                    title ?? '',
                    style: context.textTheme.bodyMedium!.copyWith(
                        fontWeight: FontWeight.bold,
                        color: context.colorScheme.onPrimary),
                  )
                ],
              ),
              actionWidget ?? Container()
            ],
          ),
        ),
        Padding(
          padding:
              const EdgeInsets.symmetric(horizontal: AppConstants.spacing10),
          child: Divider(
            color: context.colorScheme.surface,
            thickness: 1.5,
          ),
        ),
        child,
      ]),
    );
  }
}

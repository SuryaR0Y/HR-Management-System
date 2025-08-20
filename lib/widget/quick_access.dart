import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/config/routes/app_route.dart';
import 'package:hrmware/core/utils/extensions.dart';

class QuickAccess extends StatelessWidget {
  const QuickAccess({
    super.key,
    required this.title,
  });
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: () => context.push(AppRoute.changePassword),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(color: context.colorScheme.primary),
              ),
              const Icon(Icons.arrow_right_alt_rounded),
            ],
          ),
        ),
        const Divider(),
      ],
    );
  }
}

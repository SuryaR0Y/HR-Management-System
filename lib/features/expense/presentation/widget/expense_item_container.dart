import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/expense/presentation/widget/expense_webview.dart';

class ExpenseItemContainer extends StatelessWidget {
  const ExpenseItemContainer(
      {super.key,
      required this.itemIndex,
      required this.title,
      required this.amount,
      required this.date,
      required this.description,
      required this.pdf,
      required this.attachmentUrl});

  final String itemIndex;
  final String title;
  final String amount;
  final String date;
  final String description;
  final String pdf;
  final String attachmentUrl;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: context.colorScheme.onSecondary,
          border: Border.all(
            color: ColorPalette.label,
            width: 0.5,
          ),
          borderRadius: const BorderRadius.all(Radius.circular(12))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                itemIndex,
                style: context.textTheme.labelMedium?.copyWith(
                  color: ColorPalette.label,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Gap(AppConstants.spacing10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: context.textTheme.displaySmall?.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Gap(AppConstants.spacing5),
                  Text(
                    date,
                    style: context.textTheme.labelMedium?.copyWith(
                      color: ColorPalette.label,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Text(
                amount,
                style: context.textTheme.displaySmall?.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const Gap(AppConstants.spacing10),
          Text(
            description,
            style: context.textTheme.labelMedium?.copyWith(
              color: ColorPalette.label,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Gap(AppConstants.spacing10),
          attachmentUrl.isNotEmpty
              ? GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) {
                        return ExpenseWebview(
                          url: attachmentUrl,
                        );
                      },
                    ));
                  },
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                        color: context.colorScheme.surface,
                        border: Border.all(
                          color: ColorPalette.label,
                          width: 0.5,
                        ),
                        borderRadius: const BorderRadius.all(Radius.circular(12))),
                    child: Row(
                      children: [
                        const Icon(Icons.attach_file_rounded),
                        const Gap(AppConstants.spacing5),
                        Flexible(
                          child: Text(
                            pdf,
                            style: context.textTheme.labelMedium?.copyWith(
                              color: ColorPalette.primary,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                )
              : const SizedBox()
        ],
      ),
    );
  }
}

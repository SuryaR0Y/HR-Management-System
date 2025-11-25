import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/constants/list_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/widget/custom_divider.dart';
import 'package:hrmware/widget/custom_outlined_button.dart';

class ExpenseClaim extends StatefulWidget {
  const ExpenseClaim({super.key});

  @override
  State<ExpenseClaim> createState() => _ExpenseClaimState();
}

class _ExpenseClaimState extends State<ExpenseClaim> {
  final Set<int> expandedIndexes = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                ...ListConstants.expenseClaimData.asMap().entries.map((item) {
                  final index = item.key;
                  final isExpanded = expandedIndexes.contains(index);

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          if (isExpanded) {
                            expandedIndexes.remove(index);
                          } else {
                            expandedIndexes.add(index);
                          }
                        });
                      },
                      child: Container(
                          decoration: BoxDecoration(
                            color: context.colorScheme.onSecondary,
                            borderRadius: const BorderRadius.all(Radius.circular(12)),
                            boxShadow: [
                              BoxShadow(
                                color: ColorPalette.label.withValues(alpha: 0.1),
                                spreadRadius: 1,
                                blurRadius: 5,
                                offset: const Offset(0, 0),
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.all(15),
                          child: Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.value['category'] ?? '',
                                        style: context.textTheme.headlineSmall?.copyWith(fontSize: 16, fontWeight: FontWeight.bold),
                                      ),
                                      const Gap(AppConstants.spacing5),
                                      Text('${item.value['date']} - \$${item.value['amount']}',
                                          style: context.textTheme.labelMedium?.copyWith(
                                            color: ColorPalette.label,
                                            fontWeight: FontWeight.bold,
                                          )),
                                      const Gap(AppConstants.spacing5),
                                    ],
                                  ),
                                  const Spacer(),
                                  item.value['attachment'] == ''
                                      ? const SizedBox()
                                      : const Icon(
                                          Icons.attach_file,
                                          size: 22,
                                          color: ColorPalette.label,
                                        ),
                                  !isExpanded
                                      ? const Icon(
                                          Icons.keyboard_arrow_down,
                                          color: ColorPalette.label,
                                          size: 26,
                                        )
                                      : const Icon(
                                          Icons.keyboard_arrow_up,
                                          color: ColorPalette.label,
                                          size: 26,
                                        )
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  isExpanded ? const Gap(AppConstants.spacing5) : const SizedBox(),
                                  isExpanded
                                      ? const CustomDivider(
                                          dividerColor: ColorPalette.border,
                                          thickness: 1,
                                        )
                                      : const SizedBox(),
                                  isExpanded ? const Gap(AppConstants.spacing5) : const SizedBox(),
                                  isExpanded
                                      ? Text(item.value['description'],
                                          style: context.textTheme.labelMedium?.copyWith(
                                            color: ColorPalette.label,
                                          ))
                                      : const SizedBox(),
                                  isExpanded ? const Gap(AppConstants.spacing20) : const SizedBox(),
                                  isExpanded
                                      ? item.value['attachment'] != ''
                                          ? Container(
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
                                                  Text(
                                                    item.value['attachment'],
                                                    style: context.textTheme.labelMedium?.copyWith(
                                                      color: ColorPalette.primary,
                                                      fontSize: 12,
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  )
                                                ],
                                              ),
                                            )
                                          : const SizedBox()
                                      : const SizedBox()
                                ],
                              )
                            ],
                          )),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: CustomOutlinedButton(
            onPressed: () {},
            title: 'Add another item',
            icon: const Icon(
              Icons.add_circle_outline,
              color: ColorPalette.primary,
            ),
          ),
        )
      ],
    ));
  }
}

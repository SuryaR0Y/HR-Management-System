import 'package:dotted_border/dotted_border.dart';
import 'package:dropdown_textfield/dropdown_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/expense/domain/entities/expense_categories.dart';
import 'package:hrmware/features/expense/domain/entities/expense_claim_item.dart';
import 'package:hrmware/features/expense/presentation/blocs/expense_bloc.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_date_picker.dart';
import 'package:hrmware/widget/custom_divider.dart';
import 'package:hrmware/widget/custom_label.dart';
import 'package:hrmware/widget/custom_outlined_button.dart';
import 'package:hrmware/widget/custom_text_field.dart';
import 'package:hrmware/widget/dropdown_search.dart';

class ExpenseClaim extends StatefulWidget {
  const ExpenseClaim({super.key});

  @override
  State<ExpenseClaim> createState() => _ExpenseClaimState();
}

class _ExpenseClaimState extends State<ExpenseClaim> {
  late final ExpenseBloc _expenseBloc;

  final Set<int> expandedIndexes = {};
  List<ExpenseCategories> expenseType = [];
  String expenseTypeValue = '';

  List<DropDownValueModel> get expenseTypeList =>
      expenseType.map((item) => DropDownValueModel(name: item.categoryName ?? '', value: item.categoryName)).toList();

  final GlobalKey<FormState> expenseTypeFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> amountFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> dateFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> descFormKey = GlobalKey<FormState>();

  final amountController = TextEditingController();
  final dateController = TextEditingController();
  final descController = TextEditingController();

  final List<ExpenseClaimItem> expenseClaimData = [];

  @override
  void initState() {
    _expenseBloc = context.read<ExpenseBloc>();
    _expenseBloc.add(const FetchExpenseType());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: BlocConsumer<ExpenseBloc, ExpenseState>(listener: (context, state) {
      if (state is ExpenseTypeLoaded) {
        if (state.items.isNotEmpty) {
          expenseType = state.items;
        } else {
          context.showSnackBar('There are no specified expense types');
        }
      }
    }, builder: (context, state) {
      return Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: expenseClaimData.isNotEmpty
                  ? Column(
                      children: [
                        ...expenseClaimData.asMap().entries.map((item) {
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
                                                item.value.category ?? '',
                                                style: context.textTheme.headlineSmall?.copyWith(fontSize: 16, fontWeight: FontWeight.bold),
                                              ),
                                              const Gap(AppConstants.spacing5),
                                              Text('${item.value.date} - \$${item.value.reimbursementAmount}',
                                                  style: context.textTheme.labelMedium?.copyWith(
                                                    color: ColorPalette.label,
                                                    fontWeight: FontWeight.bold,
                                                  )),
                                              const Gap(AppConstants.spacing5),
                                            ],
                                          ),
                                          const Spacer(),
                                          item.value.expenseAttachment == ''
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
                                              ? Text(item.value.description ?? '',
                                                  style: context.textTheme.labelMedium?.copyWith(
                                                    color: ColorPalette.label,
                                                  ))
                                              : const SizedBox(),
                                          isExpanded ? const Gap(AppConstants.spacing20) : const SizedBox(),
                                          isExpanded
                                              ? item.value.expenseAttachment != ''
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
                                                            item.value.expenseAttachment ?? '',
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
                    )
                  : Padding(
                      padding: const EdgeInsetsGeometry.symmetric(vertical: 120),
                      child: Text(
                        'No Expense Item Added',
                        style: context.textTheme.labelMedium?.copyWith(
                          color: ColorPalette.label,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      )),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: CustomOutlinedButton(
              onPressed: () {
                showModalBottomSheet<void>(
                  context: context,
                  builder: (context) {
                    return _addExpenseForm();
                  },
                );
              },
              title: 'Add another item',
              icon: const Icon(
                Icons.add_circle_outline,
                color: ColorPalette.primary,
              ),
            ),
          )
        ],
      );
    }));
  }

  Widget _addExpenseForm() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DropdownSearch(
              label: 'Expense Type',
              dropDownList: expenseTypeList,
              formKey: expenseTypeFormKey,
              onChanged: (value) {
                expenseTypeValue = value.value;
              },
              validation: (value) {
                if (value!.isEmpty) {
                  return StringConstants.emptyField;
                }
                return null;
              },
            ),
            const Gap(AppConstants.spacing15),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CustomLabel(label: 'Amount', isRequired: false),
                const Gap(AppConstants.spacing5),
                CustomTextField(
                  label: '\$0.00',
                  textEditingController: amountController,
                  formKey: amountFormKey,
                  validation: (value) {
                    if (amountController.text.isEmpty) {
                      return 'Please Enter Amount';
                    }
                    return null;
                  },
                ),
              ],
            ),
            const Gap(AppConstants.spacing15),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CustomLabel(
                  label: 'Date',
                ),
                const Gap(AppConstants.spacing5),
                CustomDatePicker(
                  textEditingController: dateController,
                  label: 'mm/dd/yyyy',
                  formKey: dateFormKey,
                  validation: (value) {
                    if (dateController.text.isEmpty) {
                      return 'Please Enter Date';
                    }
                    return null;
                  },
                ),
              ],
            ),
            const Gap(AppConstants.spacing15),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CustomLabel(label: 'Description', isRequired: false),
                const Gap(AppConstants.spacing5),
                CustomTextField(
                  textEditingController: descController,
                  label: 'Add a short description...',
                  maxLines: 5,
                  formKey: descFormKey,
                  validation: (value) {
                    if (descController.text.isEmpty) {
                      return 'Please Enter Description';
                    }
                    return null;
                  },
                ),
              ],
            ),
            const Gap(AppConstants.spacing30),
            DottedBorder(
                options: const RectDottedBorderOptions(
                  dashPattern: [7, 4],
                  strokeWidth: 1,
                  padding: EdgeInsets.symmetric(vertical: 14),
                  color: ColorPalette.label,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.upload_file,
                      color: ColorPalette.label,
                    ),
                    const Gap(AppConstants.spacing10),
                    Text(
                      'Click to upload a receipt',
                      style: context.textTheme.bodyMedium?.copyWith(color: ColorPalette.label),
                    )
                  ],
                )),
            const Gap(AppConstants.spacing30),
            CustomButton(
                onPressed: () {
                  final expenseTypeValidate = expenseTypeFormKey.currentState?.validate() ?? false;
                  final amountValidate = amountFormKey.currentState?.validate() ?? false;
                  final dateValidate = dateFormKey.currentState?.validate() ?? false;
                  final descValidate = descFormKey.currentState?.validate() ?? false;

                  if (expenseTypeValidate && amountValidate && dateValidate && descValidate) {
                    setState(() {
                      expenseClaimData.add(ExpenseClaimItem(
                        reimbursementCategoryId: (expenseClaimData.length + 1).toString(),
                        category: expenseTypeValue,
                        date: dateController.text,
                        description: descController.text,
                        reimbursementAmount: amountController.text,
                        expenseAttachment: '',
                      ));

                      amountController.clear();
                      descController.clear();
                      dateController.clear();

                      Navigator.of(context).pop();
                    });
                  }
                },
                title: 'Done')
          ],
        ),
      ),
    );
  }
}

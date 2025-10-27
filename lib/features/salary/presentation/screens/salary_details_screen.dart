import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/leaves/presentation/widget/details_row.dart';
import 'package:hrmware/features/salary/domain/entities/salary_components.dart';
import 'package:hrmware/features/salary/presentation/bloc/salary_bloc.dart';
import 'package:hrmware/widget/custom_divider.dart';
import 'package:loader_overlay/loader_overlay.dart';

class SalaryDetailsScreen extends StatefulWidget {
  const SalaryDetailsScreen(
      {super.key,
      required this.salaryDetailsId,
      required this.totalSalaryAmount,
      required this.netPay,
      required this.ctc,
      required this.totalDeductions,
      required this.pTax,
      required this.pf,
      required this.esi});

  final String salaryDetailsId;
  final String totalSalaryAmount;
  final String netPay;
  final String ctc;
  final String totalDeductions;
  final String pTax;
  final String pf;
  final String esi;

  @override
  State<SalaryDetailsScreen> createState() => _SalaryDetailsScreenState();
}

class _SalaryDetailsScreenState extends State<SalaryDetailsScreen> {
  late final SalaryBloc _salaryBloc;

  @override
  void initState() {
    _salaryBloc = context.read<SalaryBloc>();

    _salaryBloc.add(FetchSalaryDetails(salaryDetailsId: widget.salaryDetailsId));

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colorScheme.onSecondary,
      appBar: AppBar(
        backgroundColor: context.colorScheme.onSecondary,
        centerTitle: true,
        leading: InkWell(
            onTap: () {
              GoRouter.of(context).pop();
            },
            child: Icon(
              Icons.arrow_back,
              color: context.colorScheme.onPrimary,
            )),
        title: Text(
          'Salary Details',
          style: context.textTheme.titleMedium!.copyWith(color: context.colorScheme.onPrimary, fontWeight: FontWeight.bold),
        ),
      ),
      body: BlocConsumer(
        bloc: _salaryBloc,
        listener: (context, state) {
          if (state is SalaryDetailsLoading) {
            context.loaderOverlay.show();
          }
          if (state is DownloadPaySlipLoading) {
            context.loaderOverlay.show();
          }
          if (state is SalaryError) {
            context.loaderOverlay.hide();
            context.showSnackBar(state.message);
          }
          if (state is SalaryDetailsLoaded) {
            context.loaderOverlay.hide();
          }
          if (state is DownloadPaySlipSuccess) {
            context.showSnackBar('Pay Slip downloaded successfully.');
            context.loaderOverlay.hide();
            Navigator.of(context).pop();
          }
        },
        builder: (context, state) {
          return Container(
            padding: const EdgeInsets.all(AppConstants.size10),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  if (state is SalaryDetailsLoaded) ...[
                    Container(
                      decoration: BoxDecoration(
                          color: context.colorScheme.surface,
                          border: Border.all(color: ColorPalette.border, width: 1.5),
                          borderRadius: const BorderRadius.all(Radius.circular(10))),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                            child: Text(
                              'Earnings',
                              style: context.textTheme.titleMedium!.copyWith(color: context.colorScheme.onPrimary, fontWeight: FontWeight.bold),
                            ),
                          ),
                          const CustomDivider(
                            dividerColor: ColorPalette.border,
                            thickness: 1,
                          ),
                          if (state.items.isNotEmpty) ...[
                            DetailsRow(
                                heading: 'Base Salary',
                                data: state.items.firstWhere(
                                      (element) {
                                        return element.name == 'Basic Pay';
                                      },
                                      orElse: () {
                                        return SalaryComponents();
                                      },
                                    ).amount ??
                                    'N/A'),
                            const CustomDivider(
                              dividerColor: ColorPalette.border,
                              thickness: 1,
                            ),
                            DetailsRow(
                                heading: 'House Rent Allowance (HRA)',
                                data: state.items.firstWhere(
                                      (element) {
                                        return element.name == 'HRA';
                                      },
                                      orElse: () {
                                        return SalaryComponents();
                                      },
                                    ).amount ??
                                    'N/A'),
                            const CustomDivider(
                              dividerColor: ColorPalette.border,
                              thickness: 1,
                            ),
                            DetailsRow(
                                heading: 'Incentive',
                                data: state.items.firstWhere(
                                      (element) {
                                        return element.name == 'Incentives';
                                      },
                                      orElse: () {
                                        return SalaryComponents();
                                      },
                                    ).amount ??
                                    'N/A'),
                            const CustomDivider(
                              dividerColor: ColorPalette.border,
                              thickness: 1.5,
                            ),
                          ],
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Total Earnings',
                                  style: context.textTheme.bodyMedium?.copyWith(color: ColorPalette.approved, fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  '\$ ${widget.totalSalaryAmount}',
                                  style: context.textTheme.headlineSmall
                                      ?.copyWith(fontSize: 18, color: ColorPalette.approved, fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Gap(AppConstants.spacing20),
                    Container(
                      decoration: BoxDecoration(
                          color: context.colorScheme.surface,
                          border: Border.all(color: ColorPalette.border, width: 1.5),
                          borderRadius: const BorderRadius.all(Radius.circular(10))),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                            child: Text(
                              'Deductions',
                              style: context.textTheme.titleMedium!.copyWith(color: context.colorScheme.onPrimary, fontWeight: FontWeight.bold),
                            ),
                          ),
                          const CustomDivider(
                            dividerColor: ColorPalette.border,
                            thickness: 1,
                          ),
                          DetailsRow(heading: 'Professional Tax', data: widget.pTax),
                          const CustomDivider(
                            dividerColor: ColorPalette.border,
                            thickness: 1,
                          ),
                          DetailsRow(heading: 'Provident Fund (PF)', data: widget.pf),
                          const CustomDivider(
                            dividerColor: ColorPalette.border,
                            thickness: 1,
                          ),
                          DetailsRow(heading: 'Employee State Insurance (ESI)', data: widget.esi),
                          const CustomDivider(
                            dividerColor: ColorPalette.border,
                            thickness: 1.5,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Total Deductions',
                                  style: context.textTheme.bodyMedium?.copyWith(color: ColorPalette.error, fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  '\$ ${widget.totalDeductions}',
                                  style:
                                      context.textTheme.headlineSmall?.copyWith(fontSize: 18, color: ColorPalette.error, fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Gap(AppConstants.spacing20),
                    Container(
                      decoration: BoxDecoration(
                          color: ColorPalette.iconContainer,
                          border: Border.all(color: ColorPalette.iconContainer, width: 1.5),
                          borderRadius: const BorderRadius.all(Radius.circular(12))),
                      padding: const EdgeInsets.symmetric(horizontal: 94, vertical: 12),
                      child: Column(
                        children: [
                          Text(
                            'Net pay',
                            style: context.textTheme.labelMedium?.copyWith(
                              color: context.colorScheme.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Gap(AppConstants.spacing10),
                          Text(
                            widget.netPay,
                            style: context.textTheme.headlineLarge?.copyWith(
                              color: context.colorScheme.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          )
                        ],
                      ),
                    ),
                    const Gap(AppConstants.spacing20),
                    Container(
                      decoration: BoxDecoration(
                          color: context.colorScheme.surface,
                          border: Border.all(color: ColorPalette.border, width: 1.5),
                          borderRadius: const BorderRadius.all(Radius.circular(12))),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      child: Column(
                        children: [
                          Text(
                            'Cost to Company (CTC)',
                            style: context.textTheme.labelMedium?.copyWith(
                              color: ColorPalette.label,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Gap(AppConstants.spacing10),
                          Text(
                            widget.ctc,
                            style: context.textTheme.headlineLarge?.copyWith(
                              color: context.colorScheme.onPrimary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Gap(AppConstants.spacing10),
                          Text(
                            'Includes employer contributions and other benefits',
                            style: context.textTheme.labelMedium?.copyWith(
                              color: ColorPalette.label,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    const Gap(AppConstants.spacing20),
                  ] else if (state is SalaryError) ...[
                    Center(
                      child: SizedBox(
                        height: context.height * .80,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              StringConstants.somethingWentWrong,
                              style: context.textTheme.titleLarge!.copyWith(fontWeight: FontWeight.w500),
                            ),
                            const Gap(AppConstants.spacing15),
                            Text(
                              StringConstants.unknownError,
                              style: context.textTheme.bodyMedium,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    )
                  ]
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

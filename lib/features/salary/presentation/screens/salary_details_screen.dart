import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/leaves/presentation/widget/details_row.dart';
import 'package:hrmware/features/salary/presentation/bloc/salary_bloc.dart';
import 'package:hrmware/widget/custom_divider.dart';
import 'package:loader_overlay/loader_overlay.dart';

class SalaryDetailsScreen extends StatefulWidget {
  const SalaryDetailsScreen({
    super.key,
    required this.salaryDetailsId,
    required this.grossEarnings,
    required this.netPay,
    required this.ctc,
    required this.statutoryDeductions,
    required this.statutoryEarnings,
    required this.pTax,
    required this.employeePf,
    required this.employerPf,
    required this.employeeEsi,
    required this.employerEsi,
    required this.employeeTds,
    required this.unpaidLeaves,
    required this.unpaidLeavesDeduction,
  });

  final String salaryDetailsId;
  final String grossEarnings;
  final String netPay;
  final String ctc;
  final String statutoryDeductions;
  final String statutoryEarnings;
  final String pTax;
  final String employeePf;
  final String employerPf;
  final String employeeEsi;
  final String employerEsi;
  final String employeeTds;
  final String unpaidLeaves;
  final String unpaidLeavesDeduction;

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
    return SafeArea(
      child: Scaffold(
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
                              for (int index = 0; index < state.items.length; index++) ...[
                                DetailsRow(heading: state.items[index].name ?? '', data: state.items[index].amount ?? 'N/A'),
                                const CustomDivider(
                                  dividerColor: ColorPalette.border,
                                  thickness: 1,
                                ),
                              ]
                            ],
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Gross Earnings',
                                    style: context.textTheme.bodyMedium?.copyWith(color: ColorPalette.approved, fontWeight: FontWeight.bold),
                                  ),
                                  Text(
                                    widget.grossEarnings,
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
                                'Statutory Deductions',
                                style: context.textTheme.titleMedium!.copyWith(color: context.colorScheme.onPrimary, fontWeight: FontWeight.bold),
                              ),
                            ),
                            const CustomDivider(
                              dividerColor: ColorPalette.border,
                              thickness: 1,
                            ),
                            DetailsRow(heading: 'EPF Employee\'s Contribution', data: widget.employeePf),
                            const CustomDivider(
                              dividerColor: ColorPalette.border,
                              thickness: 1,
                            ),
                            DetailsRow(heading: 'ESI Employee\'s Contribution', data: widget.employeeEsi),
                            const CustomDivider(
                              dividerColor: ColorPalette.border,
                              thickness: 1,
                            ),
                            widget.employeeTds == '0.0'
                                ? const SizedBox()
                                : DetailsRow(heading: 'TDS Employee\'s Contribution', data: widget.employeeTds),
                            widget.employeeTds == '0.0'
                                ? const SizedBox()
                                : const CustomDivider(
                                    dividerColor: ColorPalette.border,
                                    thickness: 1,
                                  ),
                            DetailsRow(heading: 'Professional Tax', data: widget.pTax),
                            const CustomDivider(
                              dividerColor: ColorPalette.border,
                              thickness: 1,
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                    child: Text(
                                      'Statutory Deductions',
                                      style: context.textTheme.bodyMedium?.copyWith(color: ColorPalette.error, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Flexible(
                                    child: Text(
                                      widget.statutoryDeductions,
                                      style: context.textTheme.headlineSmall
                                          ?.copyWith(fontSize: 18, color: ColorPalette.error, fontWeight: FontWeight.bold),
                                    ),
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
                                'Statutory Additions',
                                style: context.textTheme.titleMedium!.copyWith(color: context.colorScheme.onPrimary, fontWeight: FontWeight.bold),
                              ),
                            ),
                            const CustomDivider(
                              dividerColor: ColorPalette.border,
                              thickness: 1,
                            ),
                            DetailsRow(heading: 'EPF Employer\'s Contribution', data: widget.employerPf),
                            const CustomDivider(
                              dividerColor: ColorPalette.border,
                              thickness: 1,
                            ),
                            DetailsRow(heading: 'ESI Employer\'s Contribution', data: widget.employerEsi),
                            const CustomDivider(
                              dividerColor: ColorPalette.border,
                              thickness: 1,
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                    child: Text(
                                      'Statutory Earnings',
                                      style: context.textTheme.bodyMedium?.copyWith(color: ColorPalette.approved, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Flexible(
                                    child: Text(
                                      widget.statutoryEarnings,
                                      style: context.textTheme.headlineSmall
                                          ?.copyWith(fontSize: 18, color: ColorPalette.approved, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Gap(AppConstants.spacing20),
                      widget.unpaidLeaves == '0.0'
                          ? const SizedBox()
                          : Container(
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
                                      'Other Deductions',
                                      style:
                                          context.textTheme.titleMedium!.copyWith(color: context.colorScheme.onPrimary, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  const CustomDivider(
                                    dividerColor: ColorPalette.border,
                                    thickness: 1,
                                  ),
                                  DetailsRow(heading: 'Unpaid Leaves (${widget.unpaidLeaves} Days)', data: widget.unpaidLeavesDeduction),
                                  const Gap(AppConstants.spacing5),
                                ],
                              ),
                            ),
                      const Gap(AppConstants.spacing20),
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                            color: ColorPalette.iconContainer,
                            border: Border.all(color: ColorPalette.iconContainer, width: 1.5),
                            borderRadius: const BorderRadius.all(Radius.circular(12))),
                        padding: const EdgeInsets.symmetric(vertical: 15),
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
                      const Gap(AppConstants.spacing30),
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
      ),
    );
  }
}

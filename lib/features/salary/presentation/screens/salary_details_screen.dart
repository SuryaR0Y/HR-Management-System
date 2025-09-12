import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/leaves/presentation/widget/details_column.dart';
import 'package:hrmware/features/salary/presentation/bloc/salary_bloc.dart';
import 'package:hrmware/widget/confirmation_dialog.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_divider.dart';
import 'package:loader_overlay/loader_overlay.dart';

class SalaryDetailsScreen extends StatefulWidget {
  const SalaryDetailsScreen({super.key, required this.salaryDetailsId, required this.totalSalaryAmount});

  final String salaryDetailsId;
  final String totalSalaryAmount;

  @override
  State<SalaryDetailsScreen> createState() => _SalaryDetailsScreenState();
}

class _SalaryDetailsScreenState extends State<SalaryDetailsScreen> {
  late final SalaryBloc _salaryBloc;

  void _showDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return ConfirmationDialog(
          message: 'Are you sure you want to download this File?',
          onPressConfirmButton: () {
            context.read<SalaryBloc>().add(DownloadPaySlipEvent(widget.salaryDetailsId, 'attachment', 'file'));
            Navigator.of(context).pop();
          },
          onPressCancelButton: () {
            Navigator.of(context).pop();
          },
        );
      },
    );
  }

  @override
  void initState() {
    _salaryBloc = context.read<SalaryBloc>();

    _salaryBloc.add(FetchSalaryDetails(salaryDetailsId: widget.salaryDetailsId));

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: InkWell(
            onTap: () {
              GoRouter.of(context).pop();
            },
            child: const Icon(Icons.arrow_back)),
        title: Text(
          'Salary Details',
          style: context.textTheme.titleMedium!.copyWith(color: context.colorScheme.onPrimary),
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
                    const Gap(AppConstants.spacing10),
                    Container(
                      decoration: BoxDecoration(
                          border: Border.all(color: context.colorScheme.primary, width: 0.5),
                          borderRadius: const BorderRadius.all(Radius.circular(10))),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (state.items.isNotEmpty)
                            DetailsColumn(
                                heading: 'Basic Pay (${state.items.firstWhere(
                                      (element) {
                                        return element.name == 'Basic Pay';
                                      },
                                    ).type ?? ''}) :',
                                data: state.items.firstWhere(
                                      (element) {
                                        return element.name == 'Basic Pay';
                                      },
                                    ).amount ??
                                    ''),
                          const CustomDivider(),
                          DetailsColumn(
                              heading: 'House Rent Allowance (HRA) :',
                              data: state.items.firstWhere(
                                    (element) {
                                      return element.name == 'HRA';
                                    },
                                  ).amount ??
                                  ''),
                          const CustomDivider(),
                          DetailsColumn(
                              heading: 'Incentive :',
                              data: state.items.firstWhere(
                                    (element) {
                                      return element.name == 'Incentives';
                                    },
                                  ).amount ??
                                  ''),
                          const Gap(AppConstants.spacing10),
                        ],
                      ),
                    ),
                    const Gap(AppConstants.spacing20),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Total Amount : ${widget.totalSalaryAmount}',
                        style: context.textTheme.bodyMedium?.copyWith(fontSize: 18, color: ColorPalette.label, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const Gap(AppConstants.spacing20),
                    Align(
                      alignment: Alignment.centerRight,
                      child: CustomButton(
                        width: 200,
                        title: StringConstants.paySlipDownload,
                        onPressed: () {
                          _showDialog(context);
                        },
                      ),
                    ),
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

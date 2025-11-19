import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/leaves/presentation/blocs/leaves_bloc.dart';
import 'package:hrmware/features/leaves/presentation/screens/medical_certificate_webview.dart';
import 'package:hrmware/features/leaves/presentation/widget/details_row.dart';
import 'package:hrmware/widget/custom_divider.dart';
import 'package:loader_overlay/loader_overlay.dart';

class LeaveDetailsScreen extends StatefulWidget {
  const LeaveDetailsScreen({super.key, required this.leaveApplicationId, required this.isBack});

  final String leaveApplicationId;
  final bool isBack;

  @override
  State<LeaveDetailsScreen> createState() => _LeaveDetailsScreenState();
}

class _LeaveDetailsScreenState extends State<LeaveDetailsScreen> {
  late final LeavesBloc _leavesBloc;

  @override
  void initState() {
    super.initState();
    _leavesBloc = context.read<LeavesBloc>();
    _leavesBloc.add(FetchLeaveDetails(leaveApplicationId: widget.leaveApplicationId));
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: context.colorScheme.surface,
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: context.colorScheme.onSecondary,
          title: Text(
            StringConstants.leaves,
            style: context.textTheme.titleMedium!.copyWith(color: context.colorScheme.onPrimary, fontWeight: FontWeight.bold),
          ),
          leading: widget.isBack
              ? GestureDetector(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: Container(
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.only(left: 10),
                    child: Icon(
                      Icons.arrow_back,
                      size: 28,
                      color: context.colorScheme.onPrimary,
                    ),
                  ))
              : const SizedBox(),
        ),
        body: BlocConsumer(
          bloc: _leavesBloc,
          listener: (context, state) {
            if (state is LeavesDetailsLoading) {
              context.loaderOverlay.show();
            }
            if (state is LeavesError) {
              context.loaderOverlay.hide();
              context.showSnackBar(state.message);
            }
            if (state is LeavesDetailsLoaded) {
              context.loaderOverlay.hide();
            }
          },
          builder: (context, state) {
            return Container(
              padding: const EdgeInsets.all(AppConstants.size10),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (state is LeavesDetailsLoaded) ...[
                      Text(
                        StringConstants.requestDetails,
                        style: context.textTheme.bodyLarge!.copyWith(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      const Gap(AppConstants.spacing15),
                      Container(
                        decoration: BoxDecoration(
                            border: Border.all(color: ColorPalette.border, width: 1.5), borderRadius: const BorderRadius.all(Radius.circular(10))),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            DetailsRow(heading: 'Leave Type', data: state.items.leaveType ?? 'N/A'),
                            const CustomDivider(dividerColor: ColorPalette.border, thickness: 1.5),
                            DetailsRow(heading: 'Start Date', data: state.items.startDate ?? 'N/A'),
                            const CustomDivider(dividerColor: ColorPalette.border, thickness: 1.5),
                            DetailsRow(heading: 'End Date', data: state.items.endDate ?? 'N/A'),
                            const CustomDivider(dividerColor: ColorPalette.border, thickness: 1.5),
                            DetailsRow(heading: 'Application Date', data: state.items.leaveCreatedAt ?? 'N/A'),
                            const CustomDivider(dividerColor: ColorPalette.border, thickness: 1.5),
                            DetailsRow(heading: 'Half Day', data: state.items.halfDay ?? 'N/A'),
                            const CustomDivider(dividerColor: ColorPalette.border, thickness: 1.5),
                            DetailsRow(heading: 'Duration', data: state.items.days.toString()),
                            state.items.medicalCertificate != null && state.items.medicalCertificate!.isNotEmpty
                                ? const CustomDivider(dividerColor: ColorPalette.border, thickness: 1.5)
                                : const SizedBox(),
                            state.items.medicalCertificate != null && state.items.medicalCertificate!.isNotEmpty
                                ? GestureDetector(
                                    onTap: () {
                                      Navigator.of(context).push(MaterialPageRoute(
                                        builder: (context) {
                                          return MedicalCertificateWebview(
                                            url: state.items.medicalCertificate.toString(),
                                          );
                                        },
                                      ));
                                    },
                                    child: DetailsRow(
                                      heading: 'Medical certificate :',
                                      data: state.items.medicalCertificate.toString(),
                                      isMedicalCertificate: true,
                                    ),
                                  )
                                : const SizedBox(),
                            const Gap(AppConstants.spacing10),
                          ],
                        ),
                      ),
                      const Gap(AppConstants.spacing10),
                      Text(
                        'Approval Status',
                        style: context.textTheme.bodyLarge!.copyWith(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      const Gap(AppConstants.spacing15),
                      Container(
                        decoration: BoxDecoration(
                            border: Border.all(color: ColorPalette.border, width: 1.5), borderRadius: const BorderRadius.all(Radius.circular(10))),
                        child: Column(
                          children: [
                            DetailsRow(heading: 'Status', data: state.items.applicationStatus ?? 'N/A'),
                            DetailsRow(heading: 'Approver', data: state.items.authorizedBy ?? 'N/A'),
                            DetailsRow(heading: 'Comments', data: state.items.adminComment ?? 'N/A'),
                          ],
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

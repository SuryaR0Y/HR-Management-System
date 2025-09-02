import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/leaves/presentation/blocs/leaves_bloc.dart';
import 'package:hrmware/features/leaves/presentation/widget/details_column.dart';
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
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          StringConstants.leaves,
          style: context.textTheme.titleMedium!.copyWith(color: context.colorScheme.onPrimary),
        ),
        leading: widget.isBack
            ? GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: Container(
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.only(left: 10),
                  child: const Icon(
                    Icons.arrow_back,
                    size: 28,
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
                children: [
                  if (state is LeavesDetailsLoaded) ...[
                    Text(
                      StringConstants.leaveApplicationDetails,
                      style: context.textTheme.bodyLarge!.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const Gap(AppConstants.spacing20),
                    Container(
                      decoration: BoxDecoration(
                          border: Border.all(color: context.colorScheme.primary, width: 0.5),
                          borderRadius: const BorderRadius.all(Radius.circular(10))),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          DetailsColumn(heading: 'Application Date :', data: state.items.leaveCreatedAt ?? 'N/A'),
                          const CustomDivider(),
                          DetailsColumn(heading: 'Start Date :', data: state.items.startDate ?? 'N/A'),
                          const CustomDivider(),
                          DetailsColumn(heading: 'End Date :', data: state.items.endDate ?? 'N/A'),
                          const CustomDivider(),
                          DetailsColumn(heading: 'Leave Type :', data: state.items.leaveType ?? 'N/A'),
                          const CustomDivider(),
                          DetailsColumn(heading: 'Half Day :', data: state.items.halfDay ?? 'N/A'),
                          const CustomDivider(),
                          DetailsColumn(heading: 'Days :', data: state.items.days.toString()),
                          const CustomDivider(),
                          DetailsColumn(heading: 'Medical Certificate :', data: state.items.medicalCertificateRequired ?? 'N/A'),
                          const CustomDivider(),
                          DetailsColumn(heading: 'Reason :', data: state.items.reason ?? 'N/A'),
                          const CustomDivider(),
                          DetailsColumn(heading: 'Status :', data: state.items.applicationStatus ?? 'N/A'),
                          const CustomDivider(),
                          DetailsColumn(heading: 'Payment Type :', data: state.items.paymentType ?? 'N/A'),
                          const CustomDivider(),
                          DetailsColumn(
                              heading: 'Admin Comment :', data: state.items.adminComment!.isNotEmpty ? state.items.adminComment ?? 'N/A' : 'N/A'),
                          const CustomDivider(),
                          DetailsColumn(heading: 'Authorized By :', data: state.items.authorizedBy ?? 'N/A'),
                          const Gap(AppConstants.spacing10),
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
    );
  }
}

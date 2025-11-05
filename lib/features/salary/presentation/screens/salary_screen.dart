import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/salary/domain/entities/salary_details.dart';
import 'package:hrmware/features/salary/presentation/bloc/salary_bloc.dart';
import 'package:hrmware/features/salary/presentation/screens/salary_details_screen.dart';
import 'package:hrmware/widget/confirmation_dialog.dart';
import 'package:hrmware/widget/custom_divider.dart';
import 'package:hrmware/widget/data_card.dart';
import 'package:hrmware/widget/loader.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:loader_overlay/loader_overlay.dart';

class SalaryScreen extends StatefulWidget {
  const SalaryScreen({super.key});

  @override
  State<SalaryScreen> createState() => _SalaryScreenState();
}

class _SalaryScreenState extends State<SalaryScreen> with AutomaticKeepAliveClientMixin {
  final PagingController<int, SalaryDetails> _pagingController = PagingController(firstPageKey: 1);

  late final SalaryBloc _bloc;
  bool _hasLoadedInitial = false;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    _bloc = context.read<SalaryBloc>();

    _pagingController.addPageRequestListener((pageKey) {
      _bloc.add(FetchSalaryListEvent(pageKey: pageKey));
    });
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_hasLoadedInitial) {
      _hasLoadedInitial = true;
      _bloc.add(const FetchSalaryListEvent(pageKey: 1));
    }
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }

  void _showDialog(BuildContext context, String salaryDetailsId) {
    showDialog(
      context: context,
      builder: (context) {
        return ConfirmationDialog(
          message: 'Are you sure you want to download this File?',
          onPressConfirmButton: () {
            context.read<SalaryBloc>().add(DownloadPaySlipEvent(salaryDetailsId, 'attachment', 'file'));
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
  Widget build(BuildContext context) {
    super.build(context);
    return SafeArea(
      child: Scaffold(
          backgroundColor: context.colorScheme.surface,
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: context.colorScheme.onSecondary,
            leading: const SizedBox(),
            title: Text(
              'Salary History',
              style: context.textTheme.titleMedium!.copyWith(color: context.colorScheme.onPrimary, fontWeight: FontWeight.bold),
            ),
          ),
          body: BlocConsumer<SalaryBloc, SalaryState>(
            listener: (context, state) {
              if (state is SalaryLoaded) {
                final isLastPage = state.isLastPage;
                if (state.pageKey == 1) {
                  _pagingController.itemList = [];
                }

                if (isLastPage) {
                  _pagingController.appendLastPage(state.items);
                } else {
                  _pagingController.appendPage(state.items, state.pageKey + 1);
                }
              }

              if (state is SalaryError) {
                _pagingController.error = state.message;
                context.showSnackBar(state.message);

                context.loaderOverlay.hide();
              }

              if (state is DownloadPaySlipLoading) {
                context.loaderOverlay.show();
              }

              if (state is DownloadPaySlipSuccess) {
                context.showSnackBar('Pay Slip downloaded successfully.');
                context.loaderOverlay.hide();
              }
            },
            builder: (context, state) => RefreshIndicator(
              onRefresh: () async {
                _pagingController.refresh();
                _bloc.add(const FetchSalaryListEvent(pageKey: 1));
              },
              child: Column(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      child: PagedListView(
                          pagingController: _pagingController,
                          builderDelegate: PagedChildBuilderDelegate<SalaryDetails>(
                            firstPageProgressIndicatorBuilder: (context) => Loader(color: context.colorScheme.onPrimary),
                            newPageProgressIndicatorBuilder: (context) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: AppConstants.spacing5),
                              child: Loader(color: context.colorScheme.onPrimary),
                            ),
                            itemBuilder: (context, item, index) => Padding(
                              padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacing5, vertical: AppConstants.spacing5),
                              child: DataCard(
                                cardTitle: '${item.salaryMonth} ${item.salaryYear}',
                                color: context.colorScheme.onSecondary,
                                titleColor: context.colorScheme.onPrimary,
                                borderWidth: 1.5,
                                borderColor: ColorPalette.border,
                                action: Text(
                                  item.netSalary ?? '',
                                  style: context.textTheme.bodyMedium?.copyWith(
                                    color: context.colorScheme.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                description: Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacing10),
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            'CTC - ${item.ctc ?? ''}',
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: context.textTheme.labelMedium!.copyWith(color: ColorPalette.label),
                                          ),
                                          Text(
                                            'Net Pay',
                                            style: context.textTheme.labelMedium!.copyWith(
                                              color: ColorPalette.label,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const Gap(AppConstants.spacing10),
                                    const CustomDivider(
                                      dividerColor: ColorPalette.border,
                                      thickness: 1,
                                    ),
                                  ],
                                ),
                                bottomWidget: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        Navigator.of(context).push(MaterialPageRoute(
                                          builder: (context) {
                                            return SalaryDetailsScreen(
                                              salaryDetailsId: item.salaryDetailsId ?? '',
                                              grossEarnings: item.earnings ?? '',
                                              netPay: item.netSalary ?? 'N/A',
                                              ctc: item.ctc ?? 'N/A',
                                              statutoryDeductions: item.statutoryDeductions ?? '',
                                              statutoryEarnings: item.statutoryEarning ?? '',
                                              pTax: item.employeePtaxContribution ?? '',
                                              employeePf: item.employeePfContribution ?? '',
                                              employeeEsi: item.employeeEsiContribution ?? '',
                                              employerPf: item.employerPfContribution ?? '',
                                              employerEsi: item.employerEsiContribution ?? '',
                                              employeeTds: item.employeeTdsContribution ?? '',
                                              unpaidLeaves: item.unpaidLeavesDays ?? '0',
                                              unpaidLeavesDeduction: item.unpaidLeavesDeductionAmount ?? 'N/A',
                                            );
                                          },
                                        ));
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                            border: Border.all(color: ColorPalette.label, width: 0.4),
                                            borderRadius: const BorderRadius.all(Radius.circular(12))),
                                        padding: const EdgeInsets.all(8),
                                        child: Row(
                                          children: [
                                            const Icon(
                                              Icons.remove_red_eye_outlined,
                                              size: 20,
                                            ),
                                            const Gap(AppConstants.spacing5),
                                            Text(
                                              'View Details',
                                              style: context.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold),
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                    const Gap(AppConstants.spacing10),
                                    GestureDetector(
                                      onTap: () {
                                        _showDialog(context, item.salaryDetailsId ?? '');
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                            color: context.colorScheme.primary, borderRadius: const BorderRadius.all(Radius.circular(12))),
                                        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.arrow_downward_outlined,
                                              color: context.colorScheme.onSecondary,
                                              size: 18,
                                            ),
                                            const Gap(AppConstants.spacing5),
                                            Text(
                                              'Payslip',
                                              style: context.textTheme.labelMedium
                                                  ?.copyWith(color: context.colorScheme.onSecondary, fontWeight: FontWeight.bold),
                                            )
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                                extra: 'Leaves - ${item.totalLeaves}',
                                extraTextColor: context.colorScheme.primary,
                              ),
                            ),
                          )),
                    ),
                  ),
                ],
              ),
            ),
          )),
    );
  }
}

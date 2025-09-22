import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/endpoints/app_endpoints.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/core/token_manager/token_manager.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/leaves/domain/entities/leaves.dart';
import 'package:hrmware/features/leaves/presentation/blocs/leaves_bloc.dart';
import 'package:hrmware/features/leaves/presentation/screens/leave_details_screen.dart';
import 'package:hrmware/widget/custom_badges.dart';
import 'package:hrmware/widget/data_card.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class LeavesHistory extends StatefulWidget {
  const LeavesHistory({super.key});

  @override
  State<LeavesHistory> createState() => _LeavesHistoryState();
}

class _LeavesHistoryState extends State<LeavesHistory> {
  final PagingController<int, Leaves> _pagingController = PagingController(firstPageKey: 1);
  late final LeavesBloc _leavesBloc;

  final Dio dio = Dio();
  final TokenManager tokenManager = TokenManager();

  Map<String, dynamic> remainingLeaves = {};

  Future<void> getRemainingLeaves() async {
    try {
      final String? token = await tokenManager.token;

      final response = await dio.get(AppEndpoints.baseUrl + AppEndpoints.leaveHistory,
          queryParameters: {'items_per_page': 10, 'page': 1}, options: Options(headers: {'Authorization': 'Bearer $token'}));

      if (response.statusCode == 200) {
        remainingLeaves.clear();
        final Map<String, dynamic> result = response.data['data']['remaining_leaves'];
        remainingLeaves = result;
      } else {
        throw ServerFailure(response.statusMessage ?? StringConstants.wentWrong);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  void initState() {
    _leavesBloc = context.read<LeavesBloc>();
    _pagingController.addPageRequestListener((pageKey) {
      _leavesBloc.add(FetchLeavesEvent(pageKey: pageKey));
    });
    getRemainingLeaves();
    super.initState();
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LeavesBloc, LeavesState>(
        bloc: _leavesBloc,
        listener: (context, state) {
          if (state is LeavesLoaded) {
            final isLastPage = state.isLastPage;
            if (isLastPage) {
              _pagingController.appendLastPage(state.items);
            } else {
              final nextPageKey = (_pagingController.nextPageKey ?? 1) + 1;
              _pagingController.appendPage(state.items, nextPageKey);
            }
          } else if (state is LeavesError) {
            _pagingController.error = state.message;
          }
        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(AppConstants.spacing15),
            child: RefreshIndicator(
              onRefresh: () async {
                _pagingController.refresh();
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Gap(AppConstants.spacing10),
                  Text(
                    'Remaining Leaves',
                    style: context.textTheme.bodyLarge!.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const Gap(AppConstants.spacing15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                          decoration: BoxDecoration(
                            color: ColorPalette.iconContainer,
                            border: Border.all(color: ColorPalette.primary, width: 0.5),
                            borderRadius: const BorderRadius.all(Radius.circular(8)),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                          child: Column(
                            children: [
                              Text(
                                '${remainingLeaves['Sick Leave']?['current'] ?? 0}',
                                style: context.textTheme.displaySmall?.copyWith(
                                  color: ColorPalette.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Sick Leave (SL)',
                                style: context.textTheme.bodyMedium?.copyWith(
                                  color: context.colorScheme.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                              )
                            ],
                          )),
                      Container(
                          decoration: BoxDecoration(
                            color: ColorPalette.purpleContainer,
                            border: Border.all(color: ColorPalette.primaryFixed, width: 0.5),
                            borderRadius: const BorderRadius.all(Radius.circular(8)),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                          child: Column(
                            children: [
                              Text(
                                '${remainingLeaves['Casual Leave']?['current'] ?? 0}',
                                style: context.textTheme.displaySmall?.copyWith(
                                  color: ColorPalette.primaryFixed,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Casual Leave (CL)',
                                style: context.textTheme.bodyMedium?.copyWith(
                                  color: context.colorScheme.primaryFixed,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ))
                    ],
                  ),
                  const Gap(AppConstants.spacing15),
                  Text(
                    'Leave History',
                    style: context.textTheme.bodyLarge!.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const Gap(AppConstants.spacing15),
                  Expanded(
                    child: PagedListView<int, Leaves>(
                      pagingController: _pagingController,
                      builderDelegate: _buildDelegate(),
                    ),
                  ),
                  const Gap(AppConstants.spacing15),
                ],
              ),
            ),
          );
        });
  }
}

PagedChildBuilderDelegate<Leaves> _buildDelegate() {
  return PagedChildBuilderDelegate(
    newPageProgressIndicatorBuilder: (context) => LoadingAnimationWidget.beat(
      color: context.colorScheme.primary,
      size: AppConstants.size24,
    ),
    itemBuilder: (context, item, index) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppConstants.spacing5),
        child: GestureDetector(
          onTap: () {
            Navigator.of(context).push(MaterialPageRoute(
              builder: (context) {
                return LeaveDetailsScreen(
                  leaveApplicationId: item.leaveApplicationId ?? '',
                  isBack: true,
                );
              },
            ));
          },
          child: DataCard(
            cardTitle: item.leaveType ?? '',
            color: context.colorScheme.onSecondary,
            titleColor: context.colorScheme.onPrimary,
            borderWidth: 0.4,
            borderColor: ColorPalette.label,
            action: CustomBadges(
              title: item.status == 0
                  ? 'Pending'
                  : item.status == 1
                      ? 'Approved'
                      : item.status == 2
                          ? 'Rejected'
                          : 'N/A',
              textColor: item.status == 0
                  ? context.colorScheme.primaryFixed
                  : item.status == 1
                      ? ColorPalette.approved
                      : item.status == 2
                          ? context.colorScheme.error
                          : context.colorScheme.primaryFixed,
              backGroundColor: item.status == 0
                  ? ColorPalette.purpleContainer
                  : item.status == 1
                      ? ColorPalette.greenContainer
                      : item.status == 2
                          ? ColorPalette.redContainer
                          : ColorPalette.purpleContainer,
              isBold: true,
            ),
            description: Padding(
              padding: const EdgeInsets.only(top: 5, right: 10, left: 10),
              child: Text(
                'From: ${Helper.getFormattedDate(item.startDate ?? '')} To: ${Helper.getFormattedDate(item.endDate ?? '')}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.labelSmall!.copyWith(
                  overflow: TextOverflow.ellipsis,
                  color: ColorPalette.label,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            bottomWidget: Row(
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.paid_outlined,
                      size: 16,
                      color: ColorPalette.label,
                    ),
                    const Gap(5),
                    Text(
                      item.paymentType == 0 ? 'Unpaid' : 'paid',
                      style: context.textTheme.labelMedium?.copyWith(
                        color: ColorPalette.label,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  ],
                ),
                const Gap(AppConstants.spacing10),
                Row(
                  children: [
                    const Icon(
                      Icons.timer_outlined,
                      size: 16,
                      color: ColorPalette.label,
                    ),
                    const Gap(AppConstants.spacing5),
                    Text(
                      item.halfDay == 0 ? 'Full Day' : 'Half Day',
                      style: context.textTheme.labelMedium?.copyWith(
                        color: ColorPalette.label,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

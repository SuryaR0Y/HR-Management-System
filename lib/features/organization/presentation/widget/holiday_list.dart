import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/organization/domain/entities/holiday.dart';
import 'package:hrmware/features/organization/presentation/blocs/holiday/holiday_bloc.dart';
import 'package:hrmware/widget/custom_list_tile.dart';
import 'package:hrmware/widget/date_box_widget.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class HolidayList extends StatefulWidget {
  const HolidayList({super.key});

  @override
  State<HolidayList> createState() => _HolidayListState();
}

class _HolidayListState extends State<HolidayList> {
  final PagingController<int, Holiday> _pagingController = PagingController(firstPageKey: 1);
  late final HolidayBloc _bloc;
  int currentYear = DateTime.now().year;

  @override
  void initState() {
    _bloc = context.read<HolidayBloc>();
    _pagingController.addPageRequestListener((pageKey) {
      _bloc.add(FetchHolidayEvent(pageKey: pageKey, year: currentYear));
    });
    super.initState();
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HolidayBloc, HolidayState>(
      bloc: _bloc,
      listener: (context, state) {
        if (state is HolidayLoaded) {
          final isLastPage = state.isLastPage;
          if (isLastPage) {
            _pagingController.appendLastPage(state.items);
          } else {
            final nextPageKey = (_pagingController.nextPageKey ?? 1) + 1;
            _pagingController.appendPage(state.items, nextPageKey);
          }
        } else if (state is HolidayError) {
          _pagingController.error = state.message;
        }
      },
      builder: (context, state) {
        return RefreshIndicator(
          onRefresh: () async {
            _pagingController.refresh();
          },
          child: Expanded(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacing15, vertical: AppConstants.spacing15),
                  child: Row(
                    children: [
                      InkWell(
                        onTap: () {
                          setState(() {
                            currentYear--;
                            context.read<HolidayBloc>().add(FetchHolidayEvent(pageKey: -1, year: currentYear));
                            _pagingController.refresh();
                          });
                        },
                        child: const Icon(
                          Icons.arrow_left,
                          color: ColorPalette.label,
                          size: 35,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        currentYear.toString(),
                        style: context.textTheme.headlineSmall?.copyWith(fontSize: 25, fontWeight: FontWeight.bold),
                      ),
                      const Spacer(),
                      InkWell(
                        onTap: () {
                          setState(() {
                            currentYear++;
                            context.read<HolidayBloc>().add(FetchHolidayEvent(pageKey: -1, year: currentYear));
                            _pagingController.refresh();
                          });
                        },
                        child: const Icon(
                          Icons.arrow_right,
                          color: ColorPalette.label,
                          size: 35,
                        ),
                      )
                    ],
                  ),
                ),
                Expanded(
                  child: PagedListView<int, Holiday>(
                    pagingController: _pagingController,
                    builderDelegate: _buildDelegate(),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

PagedChildBuilderDelegate<Holiday> _buildDelegate() {
  return PagedChildBuilderDelegate(
    newPageProgressIndicatorBuilder: (context) => LoadingAnimationWidget.beat(
      color: context.colorScheme.primaryFixed,
      size: AppConstants.size24,
    ),
    itemBuilder: (context, item, index) {
      final colors = context.colorScheme;
      final onPrimary = colors.onPrimary;
      final date = DateTime.parse(item.holidayDate!);
      final month = DateFormat('MMM').format(date);
      final day = DateFormat('dd').format(date);

      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacing15, vertical: AppConstants.spacing5),
        child: CustomListTile(
          background: context.colorScheme.onSecondary,
          titleColor: onPrimary,
          subTitleColor: onPrimary,
          leading: DateBoxWidget(
            color: ColorPalette.iconContainer,
            textColor: context.colorScheme.primary,
            month: month,
            date: day,
          ),
          title: item.holidayName ?? 'N/A',
          subtitle: item.holidayDay ?? 'N/A',
        ),
      );
    },
  );
}

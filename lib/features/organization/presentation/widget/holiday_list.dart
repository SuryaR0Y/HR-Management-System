import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/organization/domain/entities/holiday.dart';
import 'package:hrmware/features/organization/presentation/bloc/organization_bloc.dart';
import 'package:hrmware/widget/custom_list_tile.dart';
import 'package:hrmware/widget/date_box_widget.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';

class HolidayList extends StatefulWidget {
  const HolidayList({super.key});

  @override
  State<HolidayList> createState() => _HolidayListState();
}

class _HolidayListState extends State<HolidayList> {
  late final OrganizationBloc _bloc;
  @override
  void initState() {
    _bloc = context.read<OrganizationBloc>();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrganizationBloc, OrganizationState>(
      bloc: _bloc,
      builder: (context, state) {
        return PagedListView<int, Holiday>(
          state: state.holidayState,
          fetchNextPage: _bloc.fetchNextPageHoliday,
          builderDelegate: PagedChildBuilderDelegate(
            itemBuilder: (context, item, index) {
              final upComing = item.upcoming;
              final colors = context.colorScheme;
              final primary = colors.primary;
              final onPrimary = colors.onPrimary;
              final primaryFixed = colors.primaryFixed;
              const opacity = .75;
              final date = DateTime.parse(item.holidayDate!);
              final month = DateFormat('MMM').format(date);
              final day = DateFormat('dd').format(date);

              return Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.spacing15,
                    vertical: AppConstants.spacing5),
                child: CustomListTile(
                  background: upComing ? primary : primary.withOpacity(opacity),
                  titleColor:
                      upComing ? onPrimary : onPrimary.withOpacity(opacity),
                  subTitleColor: onPrimary,
                  leading: DateBoxWidget(
                    color: upComing
                        ? primaryFixed
                        : primaryFixed.withOpacity(opacity),
                    month: month,
                    date: day,
                  ),
                  title: item.holidayName ?? 'N/A',
                  subtitle: item.holidayDay ?? 'N/A',
                ),
              );
            },
          ),
        );
      },
    );
  }
}

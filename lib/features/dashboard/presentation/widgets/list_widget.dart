import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/config/routes/app_route.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/dashboard/presentation/blocs/dashboard/dashboard_bloc.dart';
import 'package:hrmware/widget/container_title.dart';
import 'package:hrmware/widget/custom_list_tile.dart';
import 'package:hrmware/widget/date_box_widget.dart';
import 'package:intl/intl.dart';

class ListWidget extends StatelessWidget {
  final List<dynamic> list;
  final String title;
  final bool isNews;
  const ListWidget(
      {super.key,
      required this.list,
      required this.title,
      required this.isNews});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
      return ContainerTitle(
        iconName: Icons.newspaper,
        title: title,
        child: list.isNotEmpty
            ? ListView.builder(
                itemCount: list.length,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  final dateTime = DateTime.parse(list[index].updatedAt);
                  final monthShortName = DateFormat('MMM').format(dateTime);
                  final day = DateFormat('dd').format(dateTime);

                  return Padding(
                    padding: const EdgeInsets.all(AppConstants.spacing5),
                    child: InkWell(
                      onTap: () => {
                        context.push(AppRoute.profile),
                      },
                      child: CustomListTile(
                        leading: DateBoxWidget(
                          month: monthShortName,
                          date: day,
                        ),
                        title: isNews
                            ? list[index].newsTitle ?? ''
                            : list[index].tipsTitle ?? '',
                        subtitle: isNews
                            ? list[index].newsDescription ?? ''
                            : list[index].tipsDescription,
                        subTitleFontSize: 10,
                        titleFontSize: 12,
                      ),
                    ),
                  );
                })
            : Text(
                StringConstants.noItem,
                style: context.textTheme.bodySmall!
                    .copyWith(color: context.colorScheme.surface),
              ),
      );
    });
  }
}

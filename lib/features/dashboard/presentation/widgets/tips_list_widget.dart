import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/dashboard/presentation/blocs/dashboard/dashboard_bloc.dart';
import 'package:hrmware/features/news_and_tips/presentation/widget/news_tips_details.dart';

class TipsListWidget extends StatelessWidget {
  final List<dynamic> list;
  const TipsListWidget({super.key, required this.list});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        return list.isNotEmpty
            ? ListView.builder(
                itemCount: list.length,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return TipsItemWidget(item: list[index]);
                },
              )
            : Text(
                StringConstants.noItem,
                style: context.textTheme.bodySmall!.copyWith(
                  color: context.colorScheme.surface,
                ),
              );
      },
    );
  }
}

class TipsItemWidget extends StatefulWidget {
  final dynamic item;
  const TipsItemWidget({super.key, required this.item});

  @override
  State<TipsItemWidget> createState() => _TipsItemWidgetState();
}

class _TipsItemWidgetState extends State<TipsItemWidget> {
  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final description = Helper.removeHtmlTags(item.tipsDescription ?? 'N/A');

    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(
          builder: (context) {
            return NewsTipsDetails(
                id: item.tipsId,
                isNews: false,
                appBarTitle: StringConstants.tips,
                pageTitle: StringConstants.organizationTips,
                title: item.tipsTitle ?? '',
                description: item.tipsDescription ?? '',
                date: Helper.getFormattedDate(item.createdAt ?? ''),
                createdBy: item.createdBy ?? '',
                isBack: true);
          },
        ));
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.spacing5,
          vertical: 6,
        ),
        child: Container(
          decoration: const BoxDecoration(
            color: ColorPalette.iconContainer,
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Icon(
                  Icons.tips_and_updates_outlined,
                  color: context.colorScheme.primary,
                ),
              ),
              const Gap(AppConstants.spacing10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Gap(AppConstants.spacing5),
                    Text(
                      item.tipsTitle ?? '',
                      style: context.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const Gap(AppConstants.spacing5),
                    Text(
                      description,
                      style: context.textTheme.bodyMedium?.copyWith(color: ColorPalette.label),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Gap(AppConstants.spacing5),
                    Text(
                      StringConstants.readMore,
                      style: context.textTheme.labelMedium?.copyWith(color: context.colorScheme.primary),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

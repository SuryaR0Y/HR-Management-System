import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/profile/domain/entities/documents.dart';
import 'package:hrmware/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:hrmware/widget/data_card.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class DocumentsScreen extends StatefulWidget {
  const DocumentsScreen({super.key});

  @override
  State<DocumentsScreen> createState() => _DocumentsScreenState();
}

class _DocumentsScreenState extends State<DocumentsScreen> {
  late final ProfileBloc _profileBloc;
  String docDescription = '';

  final PagingController<int, Documents> _pagingController = PagingController(firstPageKey: 1);

  @override
  void initState() {
    _profileBloc = context.read<ProfileBloc>();
    _pagingController.addPageRequestListener((pageKey) {
      _profileBloc.add(FetchDocumentsEvent(pageKey: pageKey));
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: context.colorScheme.surface,
        title: Text(
          "Documents",
          style: context.textTheme.headlineSmall!.copyWith(fontSize: 20, color: context.colorScheme.onPrimary, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: InkWell(
          onTap: () => context.pop(true),
          child: Icon(Icons.arrow_back_sharp, color: context.colorScheme.onPrimary),
        ),
      ),
      body: BlocConsumer(
        bloc: _profileBloc,
        listener: (context, state) {
          if (state is DocumentsLoadedSuccess) {
            final isLastPage = state.isLastPage;
            if (isLastPage) {
              _pagingController.appendLastPage(state.items);
            } else {
              _pagingController.appendPage(state.items, state.pageKey + 1);
            }
          } else if (state is ProfileError) {
            _pagingController.error = state.message;
          }
        },
        builder: (context, state) {
          return RefreshIndicator(
            onRefresh: () async {
              _pagingController.refresh();
              _profileBloc.add(const FetchDocumentsEvent(pageKey: 1));
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: PagedListView<int, Documents>(pagingController: _pagingController, builderDelegate: _buildDelegate()),
            ),
          );
        },
      ),
    );
  }

  PagedChildBuilderDelegate<Documents> _buildDelegate() {
    return PagedChildBuilderDelegate(
      newPageProgressIndicatorBuilder: (context) => LoadingAnimationWidget.beat(color: context.colorScheme.primary, size: AppConstants.size24),
      itemBuilder: (context, item, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: AppConstants.spacing5),
          child: GestureDetector(
            onTap: () {},
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppConstants.spacing5),
                  child: GestureDetector(
                    onTap: () {},
                    child: DataCard(
                      cardTitle: item.title ?? '',
                      color: context.colorScheme.onSecondary,
                      titleColor: context.colorScheme.onPrimary,
                      borderWidth: 0.4,
                      borderColor: ColorPalette.label,
                      action: const SizedBox(),
                      description: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            item.description != null
                                ? Text(
                                    item.description!.isEmpty ? 'N.A.' : item.description ?? '',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: context.textTheme.labelSmall!.copyWith(
                                      overflow: TextOverflow.ellipsis,
                                      color: ColorPalette.label,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  )
                                : const Text('N.A.'),
                            const Gap(5),
                            Text(
                              'Upload Date : ${Helper.getFormattedDate(item.createdAt ?? '')}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: context.textTheme.labelSmall!.copyWith(
                                overflow: TextOverflow.ellipsis,
                                color: ColorPalette.label,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      bottomWidget: Row(
                        children: [
                          const Icon(Icons.attach_file_outlined, size: 16, color: ColorPalette.label),
                          const Gap(5),
                          Text(
                            'File Attached',
                            style: context.textTheme.labelMedium?.copyWith(color: ColorPalette.label, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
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

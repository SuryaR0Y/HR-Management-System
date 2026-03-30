import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:file_picker/file_picker.dart';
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
import 'package:hrmware/features/profile/presentation/screens/documents_webview.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_label.dart';
import 'package:hrmware/widget/custom_outlined_button.dart';
import 'package:hrmware/widget/custom_text_field.dart';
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

  final titleController = TextEditingController();
  final descController = TextEditingController();

  final GlobalKey<FormState> titleFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> descFormKey = GlobalKey<FormState>();

  List<int>? receiptFileBytes;
  String? base64String;
  String receiptFileName = '';

  void _pickFiles() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null && result.files.single.path != null) {
      File file = File(result.files.single.path!);
      List<int> bytes = file.readAsBytesSync();

      receiptFileBytes = bytes;
      base64String = Helper.encodeFromImageToBase4(receiptFileBytes ?? []);
      receiptFileName = result.files.single.name;

      // ignore: use_build_context_synchronously
      context.showSnackBar('File selected: $receiptFileName');
    } else {
      // ignore: use_build_context_synchronously
      context.showSnackBar('No file selected');
    }
  }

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
              // _profileBloc.add(const FetchDocumentsEvent(pageKey: 1));
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                children: [
                  Expanded(
                    child: PagedListView<int, Documents>(pagingController: _pagingController, builderDelegate: _buildDelegate()),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: CustomOutlinedButton(
                      onPressed: () {
                        showModalBottomSheet<void>(
                          context: context,
                          builder: (context) {
                            return _addDocumentForm();
                          },
                        );
                      },
                      title: 'Add another document',
                      icon: const Icon(Icons.add_circle_outline, color: ColorPalette.primary),
                    ),
                  ),
                ],
              ),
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
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: AppConstants.spacing5),
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) {
                          return DocumentsWebview(url: item.fileName ?? '');
                        },
                      ),
                    );
                  },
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
        );
      },
    );
  }

  Widget _addDocumentForm() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CustomLabel(label: 'Document Title', isRequired: false),
                const Gap(AppConstants.spacing5),
                CustomTextField(
                  label: 'Add a title...',
                  textEditingController: titleController,
                  formKey: titleFormKey,
                  validation: (value) {
                    if (titleController.text.isEmpty) {
                      return 'Please Enter Title';
                    }
                    return null;
                  },
                ),
              ],
            ),
            const Gap(AppConstants.spacing15),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CustomLabel(label: 'Description', isRequired: false),
                const Gap(AppConstants.spacing5),
                CustomTextField(
                  textEditingController: descController,
                  label: 'Add a short description...',
                  maxLines: 5,
                  formKey: descFormKey,
                  validation: (value) {
                    if (descController.text.isEmpty) {
                      return 'Please Enter Description';
                    }
                    return null;
                  },
                ),
              ],
            ),
            const Gap(AppConstants.spacing30),
            InkWell(
              onTap: () {
                setState(() {
                  _pickFiles();
                });
              },
              child: receiptFileName.isEmpty
                  ? DottedBorder(
                      options: const RectDottedBorderOptions(
                        dashPattern: [7, 4],
                        strokeWidth: 1,
                        padding: EdgeInsets.symmetric(vertical: 14),
                        color: ColorPalette.label,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.upload_file, color: ColorPalette.label),
                          const Gap(AppConstants.spacing10),
                          Text('Click to upload document', style: context.textTheme.bodyMedium?.copyWith(color: ColorPalette.label)),
                        ],
                      ),
                    )
                  : Padding(
                      padding: const EdgeInsets.symmetric(vertical: AppConstants.spacing10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.cloud_upload, color: ColorPalette.primary),
                          const Gap(AppConstants.spacing10),
                          Flexible(
                            child: Text(receiptFileName, style: context.textTheme.bodySmall?.copyWith(color: ColorPalette.primary)),
                          ),
                        ],
                      ),
                    ),
            ),
            const Gap(AppConstants.spacing30),
            CustomButton(
              onPressed: () {
                final titleValidate = titleFormKey.currentState?.validate() ?? false;
                final descValidate = descFormKey.currentState?.validate() ?? false;

                if (titleValidate && descValidate) {
                  setState(() {
                    titleController.clear();
                    descController.clear();
                    receiptFileName = '';
                    base64String = '';
                    receiptFileBytes = [];

                    Navigator.of(context).pop();
                  });
                }
              },
              title: 'Done',
            ),
          ],
        ),
      ),
    );
  }
}

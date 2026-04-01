import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/dashboard/presentation/blocs/user_info/user_info_bloc.dart';
import 'package:hrmware/features/profile/data/models/profile_edit_data_model.dart';
import 'package:hrmware/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_circular_avatar.dart';
import 'package:hrmware/widget/custom_date_picker.dart';
import 'package:hrmware/widget/custom_label.dart';
import 'package:hrmware/widget/custom_text_field.dart';
import 'package:hrmware/widget/loader.dart';
import 'package:hrmware/widget/value_selector.dart';
import 'package:image_picker/image_picker.dart';

class ProfileEditScreen extends StatefulWidget {
  const ProfileEditScreen({super.key, required this.userName, required this.email});

  final String userName;
  final String email;

  @override
  State<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends State<ProfileEditScreen> {
  final TextEditingController birthDateController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController panController = TextEditingController();
  final TextEditingController addressLine1Controller = TextEditingController();
  final TextEditingController addressLine2Controller = TextEditingController();
  final TextEditingController countryController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController pinCodeController = TextEditingController();

  final GlobalKey<FormState> birthDateFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> mobileFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> panFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> addressLine1FormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> addressLine2FormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> countryFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> cityFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> stateFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> pinCodeFormKey = GlobalKey<FormState>();

  List<int> imageBytes = <int>[];
  String base64String = '';
  String imagePath = '';

  String genderValue = '';
  String maritalValue = '';

  late final ProfileBloc _profileBloc;

  void getProfileImageFromGallery() async {
    final ImagePicker picker = ImagePicker();

    final image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        final XFile imageFile = image;

        imagePath = imageFile.path;

        imageBytes = File(imageFile.path).readAsBytesSync();

        base64String = Helper.encodeFromImageToBase4(imageBytes);
      });
    }
  }

  void _saveChanges() {
    context.read<ProfileBloc>().add(
      EditProfileEvent(
        ProfileEditDataModel(
          dateOfBirth: Helper.convertToYYYYMMDD(birthDateController.text),
          mobileNumber: mobileController.text,
          addressLineOne: addressLine1Controller.text,
          addressLineTwo: addressLine2Controller.text,
          panNumber: panController.text,
          city: cityController.text,
          state: stateController.text,
          pincode: pinCodeController.text,
          profilePicture: base64String.isNotEmpty ? base64String : null,
          country: countryController.text,
          sex: genderValue,
          marital: maritalValue,
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _profileBloc = context.read<ProfileBloc>();
    _profileBloc.add(const FetchProfileDetailsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: context.colorScheme.surface,
        title: Text(
          "Edit Profile",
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
          if (state is ProfileDetailsLoaded) {
            birthDateController.text = Helper.getFormattedDate(state.items.dateOfBirth ?? '');
            mobileController.text = state.items.mobileNumber ?? '';
            panController.text = state.items.panNo ?? '';
            addressLine1Controller.text = state.items.addressLineOne ?? '';
            addressLine2Controller.text = state.items.addressLineTwo ?? '';
            countryController.text = state.items.country ?? '';
            cityController.text = state.items.city ?? '';
            stateController.text = state.items.state ?? '';
            pinCodeController.text = state.items.pincode ?? '';
            genderValue = state.items.sex ?? '';
            maritalValue = state.items.marital ?? '';
            imagePath = state.items.profilePicture ?? '';
          }

          if (state is EditProfileSuccess) {
            try {
              context.read<UserInfoBloc>().add(FetchUserInfoEvent());
            } catch (_) {}

            // ignore: use_build_context_synchronously
            Future.microtask(() => Navigator.of(context).pop(true));
          }

          if (state is ProfileError) {
            context.showSnackBar(state.message);
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (state is ProfileDetailsLoading) ...[
                    const Padding(padding: EdgeInsets.only(top: 280), child: Loader()),
                  ] else if (state is EditProfileLoading) ...[
                    const Padding(padding: EdgeInsets.only(top: 280), child: Loader()),
                  ] else if (state is ProfileDetailsLoaded) ...[
                    Center(
                      child: Column(
                        children: [
                          Stack(
                            children: [
                              CustomCircularAvatar(url: imagePath, name: widget.userName, size: 40),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: InkWell(
                                  onTap: () {
                                    getProfileImageFromGallery();
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: const BoxDecoration(color: ColorPalette.iconContainer, shape: BoxShape.circle),
                                    child: const Icon(Icons.edit, size: 18, color: ColorPalette.primary),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const Gap(AppConstants.spacing10),
                          Text(
                            widget.userName,
                            style: context.textTheme.headlineSmall!.copyWith(
                              fontSize: 18,
                              color: context.colorScheme.onPrimary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Gap(AppConstants.spacing5),
                          Text(widget.email, style: context.textTheme.labelMedium?.copyWith(color: ColorPalette.label)),
                        ],
                      ),
                    ),
                    const Gap(AppConstants.spacing15),
                    Text(
                      'PERSONAL DETAILS',
                      style: context.textTheme.labelMedium?.copyWith(fontSize: 14, color: ColorPalette.label, fontWeight: FontWeight.bold),
                    ),
                    const Gap(AppConstants.spacing15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CustomLabel(label: 'Date of Birth', isRequired: true),
                        const Gap(AppConstants.spacing5),
                        CustomDatePicker(
                          textEditingController: birthDateController,
                          label: 'Date of Birth',
                          formKey: birthDateFormKey,
                          validation: (value) {
                            if (birthDateController.text.isEmpty) {
                              return StringConstants.emptyField;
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
                        const CustomLabel(label: 'Gender', isRequired: true),
                        const Gap(AppConstants.spacing5),
                        ValueSelector(
                          onChanged: (value) {
                            genderValue = value;
                          },
                          firstValue: 'Male',
                          secondValue: "Female",
                          initialValue: Helper.capitalizeFirstLetter(genderValue),
                        ),
                      ],
                    ),
                    const Gap(AppConstants.spacing15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CustomLabel(label: 'Marital Status', isRequired: true),
                        const Gap(AppConstants.spacing5),
                        ValueSelector(
                          onChanged: (value) {
                            maritalValue = value;
                          },
                          firstValue: 'Single',
                          secondValue: "Married",
                          initialValue: Helper.capitalizeFirstLetter(maritalValue),
                        ),
                      ],
                    ),
                    const Gap(AppConstants.spacing15),
                    Text(
                      'CONTACT INFORMATION',
                      style: context.textTheme.labelMedium?.copyWith(fontSize: 14, color: ColorPalette.label, fontWeight: FontWeight.bold),
                    ),
                    const Gap(AppConstants.spacing15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CustomLabel(label: 'Mobile Number', isRequired: true),
                        const Gap(AppConstants.spacing5),
                        CustomTextField(
                          label: 'Mobile',
                          textEditingController: mobileController,
                          formKey: mobileFormKey,
                          inputType: TextInputType.number,
                          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d*'))],
                          validation: (value) {
                            if (mobileController.text.isEmpty) {
                              return StringConstants.emptyField;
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
                        const CustomLabel(label: 'PAN Number', isRequired: true),
                        const Gap(AppConstants.spacing5),
                        CustomTextField(
                          label: 'PAN',
                          textEditingController: panController,
                          formKey: panFormKey,
                          inputType: TextInputType.number,
                          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d*'))],
                          validation: (value) {
                            if (panController.text.isEmpty) {
                              return StringConstants.emptyField;
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                    const Gap(AppConstants.spacing15),
                    Text(
                      'ADDRESS DETAILS',
                      style: context.textTheme.labelMedium?.copyWith(fontSize: 14, color: ColorPalette.label, fontWeight: FontWeight.bold),
                    ),
                    const Gap(AppConstants.spacing15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CustomLabel(label: 'Address Line 1', isRequired: true),
                        const Gap(AppConstants.spacing5),
                        CustomTextField(
                          label: 'Address',
                          textEditingController: addressLine1Controller,
                          formKey: addressLine1FormKey,
                          validation: (value) {
                            if (addressLine1Controller.text.isEmpty) {
                              return StringConstants.emptyField;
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
                        const CustomLabel(label: 'Address Line 2'),
                        const Gap(AppConstants.spacing5),
                        CustomTextField(label: 'Address', textEditingController: addressLine2Controller),
                      ],
                    ),
                    const Gap(AppConstants.spacing15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CustomLabel(label: 'Country', isRequired: true),
                        const Gap(AppConstants.spacing5),
                        CustomTextField(
                          label: 'Country',
                          textEditingController: countryController,
                          formKey: countryFormKey,
                          validation: (value) {
                            if (countryController.text.isEmpty) {
                              return StringConstants.emptyField;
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
                        const CustomLabel(label: 'City', isRequired: true),
                        const Gap(AppConstants.spacing5),
                        CustomTextField(
                          label: 'City',
                          textEditingController: cityController,
                          formKey: cityFormKey,
                          validation: (value) {
                            if (cityController.text.isEmpty) {
                              return StringConstants.emptyField;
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
                        const CustomLabel(label: 'State', isRequired: true),
                        const Gap(AppConstants.spacing5),
                        CustomTextField(
                          label: 'State',
                          textEditingController: stateController,
                          formKey: stateFormKey,
                          validation: (value) {
                            if (stateController.text.isEmpty) {
                              return StringConstants.emptyField;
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
                        const CustomLabel(label: 'Pin Code', isRequired: true),
                        const Gap(AppConstants.spacing5),
                        CustomTextField(
                          label: 'Pin Code',
                          textEditingController: pinCodeController,
                          formKey: pinCodeFormKey,
                          inputType: TextInputType.number,
                          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d*'))],
                          validation: (value) {
                            if (pinCodeController.text.isEmpty) {
                              return StringConstants.emptyField;
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                    const Gap(AppConstants.spacing30),
                    CustomButton(
                      onPressed: () {
                        final birthDateValidate = birthDateFormKey.currentState?.validate() ?? false;
                        final mobileValidate = mobileFormKey.currentState?.validate() ?? false;
                        final panValidate = panFormKey.currentState?.validate() ?? false;
                        final addressLine1Validate = addressLine1FormKey.currentState?.validate() ?? false;
                        final countryValidate = countryFormKey.currentState?.validate() ?? false;
                        final cityValidate = cityFormKey.currentState?.validate() ?? false;
                        final stateValidate = stateFormKey.currentState?.validate() ?? false;
                        final pinCodeValidate = pinCodeFormKey.currentState?.validate() ?? false;

                        if (birthDateValidate &&
                            mobileValidate &&
                            panValidate &&
                            addressLine1Validate &&
                            countryValidate &&
                            cityValidate &&
                            stateValidate &&
                            pinCodeValidate) {
                          _saveChanges();
                        } else {
                          context.showSnackBar(StringConstants.fillAllFields);
                        }
                      },
                      title: 'Save Changes',
                    ),
                    const Gap(AppConstants.spacing30),
                  ] else if (state is EditProfileSuccess) ...[
                    Center(
                      child: Column(
                        children: [
                          Stack(
                            children: [
                              CustomCircularAvatar(url: imagePath, name: widget.userName, size: 40),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: InkWell(
                                  onTap: () {
                                    getProfileImageFromGallery();
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: const BoxDecoration(color: ColorPalette.iconContainer, shape: BoxShape.circle),
                                    child: const Icon(Icons.edit, size: 18, color: ColorPalette.primary),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const Gap(AppConstants.spacing10),
                          Text(
                            widget.userName,
                            style: context.textTheme.headlineSmall!.copyWith(
                              fontSize: 18,
                              color: context.colorScheme.onPrimary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Gap(AppConstants.spacing5),
                          Text(widget.email, style: context.textTheme.labelMedium?.copyWith(color: ColorPalette.label)),
                        ],
                      ),
                    ),
                    const Gap(AppConstants.spacing15),
                    Text(
                      'PERSONAL DETAILS',
                      style: context.textTheme.labelMedium?.copyWith(fontSize: 14, color: ColorPalette.label, fontWeight: FontWeight.bold),
                    ),
                    const Gap(AppConstants.spacing15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CustomLabel(label: 'Date of Birth', isRequired: true),
                        const Gap(AppConstants.spacing5),
                        CustomDatePicker(
                          textEditingController: birthDateController,
                          label: 'Date of Birth',
                          formKey: birthDateFormKey,
                          validation: (value) {
                            if (birthDateController.text.isEmpty) {
                              return StringConstants.emptyField;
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
                        const CustomLabel(label: 'Gender', isRequired: true),
                        const Gap(AppConstants.spacing5),
                        ValueSelector(
                          onChanged: (value) {
                            genderValue = value;
                          },
                          firstValue: 'Male',
                          secondValue: "Female",
                          initialValue: genderValue,
                        ),
                      ],
                    ),
                    const Gap(AppConstants.spacing15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CustomLabel(label: 'Marital Status', isRequired: true),
                        const Gap(AppConstants.spacing5),
                        ValueSelector(
                          onChanged: (value) {
                            maritalValue = value;
                          },
                          firstValue: 'Single',
                          secondValue: "Married",
                          initialValue: maritalValue,
                        ),
                      ],
                    ),
                    const Gap(AppConstants.spacing15),
                    Text(
                      'CONTACT INFORMATION',
                      style: context.textTheme.labelMedium?.copyWith(fontSize: 14, color: ColorPalette.label, fontWeight: FontWeight.bold),
                    ),
                    const Gap(AppConstants.spacing15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CustomLabel(label: 'Mobile Number', isRequired: true),
                        const Gap(AppConstants.spacing5),
                        CustomTextField(
                          label: 'Mobile',
                          textEditingController: mobileController,
                          formKey: mobileFormKey,
                          validation: (value) {
                            if (mobileController.text.isEmpty) {
                              return StringConstants.emptyField;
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
                        const CustomLabel(label: 'PAN Number', isRequired: true),
                        const Gap(AppConstants.spacing5),
                        CustomTextField(
                          label: 'PAN',
                          textEditingController: panController,
                          formKey: panFormKey,
                          validation: (value) {
                            if (panController.text.isEmpty) {
                              return StringConstants.emptyField;
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                    const Gap(AppConstants.spacing15),
                    Text(
                      'ADDRESS DETAILS',
                      style: context.textTheme.labelMedium?.copyWith(fontSize: 14, color: ColorPalette.label, fontWeight: FontWeight.bold),
                    ),
                    const Gap(AppConstants.spacing15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CustomLabel(label: 'Address Line 1', isRequired: true),
                        const Gap(AppConstants.spacing5),
                        CustomTextField(
                          label: 'Address',
                          textEditingController: addressLine1Controller,
                          formKey: addressLine1FormKey,
                          validation: (value) {
                            if (addressLine1Controller.text.isEmpty) {
                              return StringConstants.emptyField;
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
                        const CustomLabel(label: 'Address Line 2'),
                        const Gap(AppConstants.spacing5),
                        CustomTextField(label: 'Address', textEditingController: addressLine2Controller),
                      ],
                    ),
                    const Gap(AppConstants.spacing15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CustomLabel(label: 'Country', isRequired: true),
                        const Gap(AppConstants.spacing5),
                        CustomTextField(
                          label: 'Country',
                          textEditingController: countryController,
                          formKey: countryFormKey,
                          validation: (value) {
                            if (countryController.text.isEmpty) {
                              return StringConstants.emptyField;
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
                        const CustomLabel(label: 'City', isRequired: true),
                        const Gap(AppConstants.spacing5),
                        CustomTextField(
                          label: 'City',
                          textEditingController: cityController,
                          formKey: cityFormKey,
                          validation: (value) {
                            if (cityController.text.isEmpty) {
                              return StringConstants.emptyField;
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
                        const CustomLabel(label: 'State', isRequired: true),
                        const Gap(AppConstants.spacing5),
                        CustomTextField(
                          label: 'State',
                          textEditingController: stateController,
                          formKey: stateFormKey,
                          validation: (value) {
                            if (stateController.text.isEmpty) {
                              return StringConstants.emptyField;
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
                        const CustomLabel(label: 'Pin Code', isRequired: true),
                        const Gap(AppConstants.spacing5),
                        CustomTextField(
                          label: 'Pin Code',
                          textEditingController: pinCodeController,
                          formKey: pinCodeFormKey,
                          validation: (value) {
                            if (pinCodeController.text.isEmpty) {
                              return StringConstants.emptyField;
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                    const Gap(AppConstants.spacing30),
                    CustomButton(
                      onPressed: () {
                        final birthDateValidate = birthDateFormKey.currentState?.validate() ?? false;
                        final mobileValidate = mobileFormKey.currentState?.validate() ?? false;
                        final panValidate = panFormKey.currentState?.validate() ?? false;
                        final addressLine1Validate = addressLine1FormKey.currentState?.validate() ?? false;
                        final countryValidate = countryFormKey.currentState?.validate() ?? false;
                        final cityValidate = cityFormKey.currentState?.validate() ?? false;
                        final stateValidate = stateFormKey.currentState?.validate() ?? false;
                        final pinCodeValidate = pinCodeFormKey.currentState?.validate() ?? false;

                        if (birthDateValidate &&
                            mobileValidate &&
                            panValidate &&
                            addressLine1Validate &&
                            countryValidate &&
                            cityValidate &&
                            stateValidate &&
                            pinCodeValidate) {
                          _saveChanges();
                        } else {
                          context.showSnackBar(StringConstants.fillAllFields);
                        }
                      },
                      title: 'Save Changes',
                    ),
                    const Gap(AppConstants.spacing30),
                  ] else ...[
                    Center(
                      child: SizedBox(
                        height: context.height * .80,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(StringConstants.somethingWentWrong, style: context.textTheme.titleLarge!.copyWith(fontWeight: FontWeight.w500)),
                            const Gap(AppConstants.spacing15),
                            Text(StringConstants.unknownError, style: context.textTheme.bodyMedium, textAlign: TextAlign.center),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

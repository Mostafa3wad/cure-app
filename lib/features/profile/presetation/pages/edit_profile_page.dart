import 'dart:io';

import 'package:cure_app/core/di/injection_container.dart';
import 'package:cure_app/core/extenstions/extenstions.dart';
import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/core/utils/app_dialogs.dart';
import 'package:cure_app/core/utils/app_strings.dart';
import 'package:cure_app/core/utils/validators.dart';
import 'package:cure_app/core/widgets/app_custom_button.dart';
import 'package:cure_app/core/widgets/custom_text_field.dart';
import 'package:cure_app/core/widgets/phone_number_text_field_widget.dart';
import 'package:cure_app/features/center_home/presentation/pages/center_home.dart';
import 'package:cure_app/features/profile/domain/entities/profile_entity.dart';
import 'package:cure_app/features/profile/presetation/cubit/profile_cubit.dart';
import 'package:cure_app/features/profile/presetation/widgets/birthday_selectors_widget.dart';
import 'package:cure_app/features/profile/presetation/widgets/profile_picture_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

// ignore: must_be_immutable
class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  final cubit = sl<ProfileCubit>();

  ProfileEntity? user;
  DateTime? selectedDate;
  File? imageFile;

  @override
  void initState() {
    super.initState();
    user = cubit.userData;

    if (user != null) {
      if (user!.name.isNotEmpty) _nameController.text = user!.name;
      if (user!.email.isNotEmpty) _emailController.text = user!.email;
      if (user!.phoneNumber.isNotEmpty) {
        _phoneController.text = user!.phoneNumber;
      }
      if (user!.address != null && user!.address!.isNotEmpty) {
        _addressController.text = user!.address!;
      }
      if (user!.birthDate.year == 1) {
        selectedDate = DateTime.now();
      } else {
        selectedDate = user!.birthDate;
      }
    } else {
      selectedDate = DateTime.now();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: cubit,
      child: Form(
        key: _formKey,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: AppColours.backgroundcolor,
            leading: IconButton(
              onPressed: () {
                MediaQuery.of(context).viewInsets.bottom == 0
                    ? context.pop()
                    : FocusScope.of(context).unfocus();
              },
              icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 24),
            ),
          ),
          body: BlocConsumer<ProfileCubit, ProfileState>(
            listener: (context, state) {
              if (state is ProfileUpdateState) {
                if (state.isLoading) {
                  AppDialogs.showLoadingDialog(context);
                } else if (state.errorMessage != null) {
                  context.pop();
                  AppDialogs.showErrorDialog(
                    context,
                    message: state.errorMessage ?? '',
                  );
                } else if (state.successMessage != null) {
                  context.pop();
                  AppDialogs.showSuccessSnackbar(
                    context,
                    message: state.successMessage ?? '',
                  );
                  context.pushAndRemoveUntil(
                    const CenterHomePage(selectedIndex: 3),
                  );
                }
              }
            },
            builder: (context, state) {
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      ProfilePictureWidget(
                        imageUrl: user?.imgUrl,
                        onImagePicked: (file) => imageFile = file,
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        user?.name ?? '',
                        style: AppTextStyles.georgiaSubheading,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            AppAssets.iconsAppBarLocationIcon,
                            width: 16.w,
                            height: 16.h,
                            color: AppColours.textsecondarycolor,
                          ),
                          SizedBox(width: 4.w),
                          Flexible(
                            child: Text(
                              user?.address ?? 'Address',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.montserratButtonMedium
                                  .copyWith(
                                    color: AppColours.textsecondarycolor,
                                  ),
                            ),
                          ),
                          SizedBox(width: 4.w),
                          SvgPicture.asset(
                            AppAssets.iconsDownArrow,
                            width: 16.w,
                            height: 16.h,
                            colorFilter: const ColorFilter.mode(
                              AppColours.textsecondarycolor,
                              BlendMode.srcIn,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 60.h),
                      CustomTextField(
                        validator: (value) => Validators.isValidName(value),
                        controller: _nameController,
                        textInputAction: TextInputAction.next,
                        hintText: AppStrings.nameHint,
                        prefixIconPath: AppAssets.userIcon,
                        hintStyle: AppTextStyles.montserratButtonMedium
                            .copyWith(color: AppColours.naturalcolor),
                      ),
                      SizedBox(height: 24.h),
                      CustomTextField(
                        validator: (value) => Validators.isValidEmail(value),
                        controller: _emailController,
                        textInputAction: TextInputAction.next,
                        hintText: AppStrings.emailHint,
                        prefixIconPath: AppAssets.emailIcon,
                        hintStyle: AppTextStyles.montserratButtonMedium
                            .copyWith(color: AppColours.naturalcolor),
                      ),
                      SizedBox(height: 24.h),
                      CustomTextField(
                        validator: (value) => Validators.isValidAddress(value),
                        controller: _addressController,
                        textInputAction: TextInputAction.next,
                        hintText: AppStrings.addressHint,
                        prefixIconPath: AppAssets.addressIcon,
                        hintStyle: AppTextStyles.montserratButtonMedium
                            .copyWith(color: AppColours.naturalcolor),
                      ),
                      SizedBox(height: 24.h),
                      PhoneNumberTextFieldWidget(
                        controller: _phoneController,
                        hint: AppStrings.phoneNumberhint,
                      ),
                      SizedBox(height: 24.h),
                      Row(
                        children: [
                          Text(
                            AppStrings.selectBirthdayString,
                            style: AppTextStyles.montserratButtonMedium,
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h),
                      BirthdaySelectorsWidget(
                        selectedDate: selectedDate!,
                        onDateChanged: (date) => selectedDate = date,
                      ),
                      SizedBox(height: 40.h),
                      AppCustomButton(
                        size: Size(double.infinity, 48.h),
                        text: AppStrings.editProfileButton,
                        textStyle: AppTextStyles.montserratButtonMedium
                            .copyWith(color: AppColours.backgroundcolor),
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            if (selectedDate != null &&
                                selectedDate!.isAfter(DateTime.now())) {
                              AppDialogs.showErrorDialog(
                                context,
                                message:
                                    "Birthday Input should be in past date only",
                              );
                              return;
                            }
                            cubit.updateProfile(
                              imgPath: imageFile?.path,
                              userProfile: ProfileEntity(
                                name: _nameController.text.trim(),
                                email: _emailController.text.trim(),
                                birthDate: selectedDate ?? DateTime.now(),
                                phoneNumber: _phoneController.text.trim(),
                                address: _addressController.text.trim(),
                              ),
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

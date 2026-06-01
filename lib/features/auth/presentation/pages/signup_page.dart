import 'package:cure_app/core/extenstions/extenstions.dart';
import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/core/utils/app_dialogs.dart';
import 'package:cure_app/core/utils/app_strings.dart';
import 'package:cure_app/core/utils/validators.dart';
import 'package:cure_app/core/widgets/app_back_button.dart';
import 'package:cure_app/core/widgets/app_custom_button.dart';
import 'package:cure_app/core/widgets/custom_text_field.dart';
import 'package:cure_app/core/widgets/phone_number_text_field_widget.dart';
import 'package:cure_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:cure_app/features/auth/presentation/pages/otp_verification_page.dart';
import 'package:cure_app/features/auth/presentation/pages/signin_page.dart';
import 'package:cure_app/features/auth/presentation/widgets/already_have_account_widget.dart';
import 'package:cure_app/features/auth/presentation/widgets/remember_me_widget.dart';
import 'package:cure_app/features/auth/presentation/widgets/separate_widget.dart';
import 'package:cure_app/features/auth/presentation/widgets/sign_with_social_widget.dart';
import 'package:cure_app/features/center_home/presentation/pages/center_home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class SignupPage extends StatelessWidget {
  SignupPage({super.key});
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneNumberController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          leading: Navigator.canPop(context) ? const AppBackButton() : null,
          backgroundColor: AppColours.backgroundcolor,
        ),
        body: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is AuthSuccess) {
              context.pop();
              context.pushTo(
                OTPVerificationPage(
                  phoneNumber: _phoneNumberController.text,
                  isLogin: false,
                ),
              );
            } else if (state is AuthError) {
              context.pop();
              AppDialogs.showErrorDialog(context, message: state.message);
            } else if (state is AuthLoading) {
              AppDialogs.showLoadingDialog(context);
            } else if (state is GetProfileDataSuccess) {
              context.pop();
              context.pushAndRemoveUntil(const CenterHomePage());
            }
          },
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      AppAssets.heartPulse,
                      width: 60.w,
                      height: 60.h,
                      colorFilter: const ColorFilter.mode(
                        AppColours.primarycolor,
                        BlendMode.srcIn,
                      ),
                    ),
                    SizedBox(height: 32.h),
                    Text(
                      AppStrings.signupTitle,
                      style: AppTextStyles.georgiaH2,
                    ),
                    SizedBox(height: 63.h),
                    CustomTextField(
                      validator: (value) => Validators.isValidName(value),
                      controller: _nameController,
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.name,
                      hintText: AppStrings.nameHint,
                      prefixIconPath: AppAssets.userIcon,
                      hintStyle: AppTextStyles.montserratButtonMedium.copyWith(
                        color: AppColours.naturalcolor,
                      ),
                    ),
                    SizedBox(height: 24.h),
                    CustomTextField(
                      validator: (value) => Validators.isValidEmail(value),
                      controller: _emailController,
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.emailAddress,
                      hintText: AppStrings.emailHint,
                      prefixIconPath: AppAssets.emailIcon,
                      hintStyle: AppTextStyles.montserratButtonMedium.copyWith(
                        color: AppColours.naturalcolor,
                      ),
                    ),
                    SizedBox(height: 24.h),
                    PhoneNumberTextFieldWidget(
                      controller: _phoneNumberController,
                    ),
                    SizedBox(height: 24.h),
                    const RememberMeWidget(),
                    const Spacer(),
                    AppCustomButton(
                      text: AppStrings.signupbutton,
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          String rawNumber = _phoneNumberController.text.trim();
                          final finalNumber = rawNumber;
                          context.read<AuthCubit>().register(
                            _nameController.text.trim(),
                            _emailController.text.trim(),
                            finalNumber,
                          );
                        }
                      },
                      textStyle: AppTextStyles.montserratButtonMedium.copyWith(
                        color: AppColours.backgroundcolor,
                      ),
                      size: Size(396.w, 48.h),
                      backgroundColor: AppColours.primarycolor,
                    ),
                    const Spacer(),
                    const SeparateWidget(),
                    SizedBox(height: 24.h),
                    SignInWithSocialWidget(
                      isLogin: false,
                      onGoogleTab: () =>
                          context.read<AuthCubit>().signInWithGoogle(),
                    ),
                    const Spacer(),
                    AlreadyHaveAccountWidget(
                      onPressed: () {
                        context.pushReplacement(SigninPage());
                      },
                    ),
                    const Spacer(),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

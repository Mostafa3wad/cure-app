import 'package:cure_app/core/logging/app_logger.dart';
import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/core/utils/app_dialogs.dart';
import 'package:cure_app/core/utils/app_strings.dart';
import 'package:cure_app/core/extenstions/extenstions.dart';
import 'package:cure_app/core/widgets/app_back_button.dart';
import 'package:cure_app/core/widgets/app_custom_button.dart';
import 'package:cure_app/core/widgets/phone_number_text_field_widget.dart';
import 'package:cure_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:cure_app/features/auth/presentation/pages/otp_verification_page.dart';
import 'package:cure_app/features/auth/presentation/pages/signup_page.dart';
import 'package:cure_app/features/auth/presentation/widgets/dont_have_account_widget.dart';
import 'package:cure_app/features/auth/presentation/widgets/separate_widget.dart';
import 'package:cure_app/features/auth/presentation/widgets/sign_with_social_widget.dart';
import 'package:cure_app/features/center_home/presentation/pages/center_home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SigninPage extends StatelessWidget {
  SigninPage({super.key});
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _phoneNumberController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: AppColours.backgroundcolor,
          leading: Navigator.canPop(context) ? const AppBackButton() : null,
        ),
        body: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is AuthLoading) {
              AppDialogs.showLoadingDialog(context);
            } else if (state is AuthSuccess) {
              context.pop();
              context.pushTo(
                OTPVerificationPage(
                  phoneNumber: _phoneNumberController.text,
                  isLogin: true,
                ),
              );
            } else if (state is AuthError) {
              context.pop();
              AppLogger().error(state.message.toString());
              AppDialogs.showErrorDialog(context, message: state.message);
            } else if (state is VerifyRegisterRequired) {
              context.pop();
              context.pushTo(
                OTPVerificationPage(
                  phoneNumber: _phoneNumberController.text,
                  isLogin: false,
                ),
              );
            } else if (state is GetProfileDataSuccess) {
              context.pop();
              context.pushAndRemoveUntil(const CenterHomePage());
            }
          },
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Image.asset(
                      AppAssets.welcomeImage,
                      width: 250.w,
                      height: 211.h,
                    ),
                  ),
                  SizedBox(height: 32.h),
                  Text(AppStrings.signinTitle, style: AppTextStyles.georgiaH3),
                  SizedBox(height: 32.h),
                  PhoneNumberTextFieldWidget(
                    controller: _phoneNumberController,
                  ),
                  SizedBox(height: 32.h),
                  AppCustomButton(
                    size: Size(396.w, 48.h),
                    text: AppStrings.signInWithPhonebutton,
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        String rawNumber = _phoneNumberController.text.trim();
                        final fullNumber = rawNumber;
                        context.read<AuthCubit>().login(fullNumber);
                      }
                    },
                    textStyle: AppTextStyles.montserratButtonMedium.copyWith(
                      color: AppColours.backgroundcolor,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  const SeparateWidget(),
                  SizedBox(height: 16.h),
                  SignInWithSocialWidget(
                    onGoogleTab: () =>
                        context.read<AuthCubit>().signInWithGoogle(),
                    isLogin: true,
                  ),
                  DontHaveAccountWidget(
                    onPressed: () => context.pushReplacement(SignupPage()),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

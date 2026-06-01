import 'dart:async';
import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/utils/app_dialogs.dart';
import 'package:cure_app/core/utils/app_strings.dart';
import 'package:cure_app/core/extenstions/extenstions.dart';
import 'package:cure_app/core/widgets/app_back_button.dart';
import 'package:cure_app/core/widgets/app_custom_button.dart';
import 'package:cure_app/core/widgets/app_text_button.dart';
import 'package:cure_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:cure_app/features/auth/presentation/pages/signin_page.dart';
import 'package:cure_app/features/center_home/presentation/pages/center_home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';

class OTPVerificationPage extends StatefulWidget {
  const OTPVerificationPage({
    super.key,
    required this.phoneNumber,
    required this.isLogin,
  });
  final bool isLogin;
  final String phoneNumber;

  @override
  State<OTPVerificationPage> createState() => _OTPVerificationPageState();
}

class _OTPVerificationPageState extends State<OTPVerificationPage> {
  final TextEditingController _otpController = TextEditingController();
  int otpTime = 60;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startOTPTimer();
  }

  void _startOTPTimer() {
    _timer?.cancel();
    setState(() => otpTime = 60);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (otpTime > 0) {
        setState(() => otpTime--);
      } else {
        timer.cancel();
      }
    });
  }

  void _stoptimer() {
    setState(() {
      otpTime = 0;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isTimerFinished = otpTime == 0;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColours.backgroundcolor,
        leading: const AppBackButton(),
        title: Text(
          AppStrings.otpVerificationTitle,
          style: AppTextStyles.georgiaSubheading,
        ),
        centerTitle: true,
      ),
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          void safePop(BuildContext ctx) {
            if (Navigator.of(ctx).canPop()) {
              Navigator.of(ctx).pop();
            }
          }

          if (state is AuthError) {
            safePop(context);
            AppDialogs.showErrorDialog(context, message: state.message);
          } else if (state is VerifyLoading) {
            AppDialogs.showLoadingDialog(context);
          } else if (state is OtpResent) {
            safePop(context);
            _startOTPTimer();
          } else if (state is GetProfileDataSuccess) {
            safePop(context);
            context.pushAndRemoveUntil(const CenterHomePage());
          } else if (state is OtpExpired) {
            safePop(context);
            _stoptimer();
            AppDialogs.showErrorDialog(context, message: state.message);
          }
        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Center(
              child: Column(
                children: [
                  SizedBox(height: 100.h),
                  Text(
                    textAlign: TextAlign.center,
                    AppStrings.otpVerificationNumMessage + widget.phoneNumber,
                    style: AppTextStyles.montserratButton.copyWith(
                      color: AppColours.textthirdcolor,
                    ),
                  ),
                  SizedBox(height: 70.h),
                  Pinput(
                    autofocus: false,
                    controller: _otpController,
                    onCompleted: (value) => _verifyOTP(context),
                    followingPinTheme: PinTheme(
                      width: 62.w,
                      height: 63.h,
                      textStyle: AppTextStyles.montserratH3.copyWith(
                        color: AppColours.textcolor,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4.r),
                        color: AppColours.backgroundsecondarycolor,
                      ),
                    ),
                    submittedPinTheme: PinTheme(
                      width: 62.w,
                      height: 63.h,
                      textStyle: AppTextStyles.montserratH2.copyWith(
                        color: AppColours.textcolor,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4.r),
                        border: Border.all(
                          color: AppColours.primarycolor,
                          width: 1.w,
                        ),
                        color: AppColours.accentcolor,
                      ),
                    ),
                    focusedPinTheme: PinTheme(
                      width: 62.w,
                      height: 63.h,
                      textStyle: AppTextStyles.montserratH3.copyWith(
                        color: AppColours.textcolor,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4.r),
                        color: AppColours.backgroundsecondarycolor,
                      ),
                    ),
                    defaultPinTheme: PinTheme(
                      width: 62.w,
                      height: 63.h,
                      textStyle: AppTextStyles.montserratH3.copyWith(
                        color: AppColours.textcolor,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4.r),
                        color: AppColours.backgroundsecondarycolor,
                      ),
                    ),
                  ),
                  SizedBox(height: 50.h),
                  isTimerFinished
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            AppTextButton(
                              text: AppStrings.otpResendButton,
                              alignment: Alignment.center,
                              onPressed: () {
                                String phoneNumber = widget.phoneNumber;
                                final finalNumber = phoneNumber.trim();
                                context.read<AuthCubit>().resendOtp(
                                  finalNumber,
                                );
                              },
                            ),
                            Text(
                              AppStrings.orString,
                              style: AppTextStyles.montserratCaption.copyWith(
                                color: AppColours.textthirdcolor,
                              ),
                            ),
                            SizedBox(width: 10.w),
                            AppTextButton(
                              text: AppStrings.enterAnotherNumberButton,
                              onPressed: () {
                                context.pushReplacement(SigninPage());
                              },
                              alignment: Alignment.center,
                            ),
                          ],
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              AppStrings.otpResendCodeIn,
                              style: AppTextStyles.montserratCaption.copyWith(
                                color: AppColours.textthirdcolor,
                              ),
                            ),
                            Text(
                              ' $otpTime ',
                              style: AppTextStyles.montserratButtonMedium
                                  .copyWith(color: AppColours.primarycolor),
                            ),
                            Text(
                              AppStrings.secString,
                              style: AppTextStyles.montserratCaption.copyWith(
                                color: AppColours.textthirdcolor,
                              ),
                            ),
                          ],
                        ),

                  SizedBox(height: 50.h),
                  AppCustomButton(
                    size: Size(396.w, 48.h),
                    backgroundColor: AppColours.primarycolor,
                    textStyle: AppTextStyles.montserratButtonMedium.copyWith(
                      color: AppColours.backgroundcolor,
                    ),
                    text: AppStrings.verifyButton,
                    onPressed: () {
                      _verifyOTP(context);
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _verifyOTP(BuildContext context) {
    final finalNumber = widget.phoneNumber.trim();
    if (widget.isLogin) {
      context.read<AuthCubit>().verifyLogin(
        finalNumber,
        _otpController.text.trim(),
      );
    } else {
      context.read<AuthCubit>().verifyRegister(
        finalNumber,
        _otpController.text.trim(),
      );
    }
  }
}

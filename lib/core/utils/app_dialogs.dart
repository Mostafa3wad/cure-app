import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/widgets/app_custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppDialogs {
  static void showLoadingDialog(BuildContext context, {String? message}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) {
        return Dialog(
          backgroundColor: AppColours.backgroundcolor,
          
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 30.h, horizontal: 20.w),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(
                    color: AppColours.primarycolor,
                    strokeWidth: 3.w,
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    message ?? "Please wait...",
                    style: AppTextStyles.montserratButtonMedium.copyWith(
                      color: AppColours.textsecondarycolor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  static Future<void> showErrorDialog(
    BuildContext context, {
    required String message,
    String? title,
  }) async {
    await showDialog(
      context: context,
      builder: (_) {
        return Dialog(
          backgroundColor: AppColours.backgroundcolor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(20.w),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.error_outline,
                    color: Colors.redAccent,
                    size: 40.w,
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    title ?? "Error",
                    style: AppTextStyles.georgiaH3.copyWith(color: Colors.red),
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.montserratButtonMedium.copyWith(
                      color: AppColours.textsecondarycolor,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(
                      "OK",
                      style: AppTextStyles.montserratButtonMedium.copyWith(
                        color: AppColours.primarycolor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  static Future<void> showConfirmationDialog(
    BuildContext context, {
    required String title,
    required String message,
    required String confirmText,
    Color? confirmColor,
    required VoidCallback onConfirm,
    VoidCallback? onCancel,
  }) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) {
        return Dialog(
          alignment: Alignment.bottomCenter,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(34.r),
              topRight: Radius.circular(34.r),
            ),
          ),
          insetPadding: EdgeInsets.zero,
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(20.w),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(title, style: AppTextStyles.georgiaH3),
                  SizedBox(height: 12.h),
                  Divider(height: 1.h, color: AppColours.bordercolor),
                  SizedBox(height: 16.h),
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.montserratButtonMedium.copyWith(
                      color: AppColours.textsecondarycolor,
                    ),
                  ),
                  SizedBox(height: 24.h),
                  Row(
                    children: [
                      Expanded(
                        child: TextButton(
                          style: TextButton.styleFrom(
                            backgroundColor: AppColours.bordercolor,
                          ),
                          onPressed: onCancel ?? () => Navigator.pop(context),
                          child: Text(
                            "Cancel",
                            style: AppTextStyles.montserratCaptionMedium
                                .copyWith(color: AppColours.textcolor),
                          ),
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: TextButton(
                          style: TextButton.styleFrom(
                            backgroundColor:
                                confirmColor ?? AppColours.primarycolor,
                          ),
                          onPressed: onConfirm,
                          child: Text(
                            confirmText,
                            style: AppTextStyles.montserratCaptionMedium
                                .copyWith(color: AppColours.backgroundcolor),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  static void showSuccessSnackbar(
    BuildContext context, {
    required String message,
    String? title,
    Duration duration = const Duration(seconds: 3),
  }) {
    final snackBar = SnackBar(
      duration: duration,
      backgroundColor: AppColours.successcolor,
      content: Row(
        children: [
          const Icon(Icons.check_circle_outline, color: Colors.white),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              message,
              style: AppTextStyles.montserratButtonMedium.copyWith(
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
    );

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }

  static Future<void> showOptionsBottomSheet(
    BuildContext context, {
    required String title,
    required String option1Text,
    required String option2Text,
    required VoidCallback onOption1,
    required VoidCallback onOption2,
  }) async {
    await showModalBottomSheet(
      context: context,
      backgroundColor: AppColours.backgroundcolor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(34.r),
          topRight: Radius.circular(34.r),
        ),
      ),
      builder: (_) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: AppTextStyles.georgiaH3,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16.h),
              Divider(height: 1.h, color: AppColours.bordercolor),
              SizedBox(height: 24.h),
              AppCustomButton(
                size: Size(double.infinity, 48.h),
                text: option1Text,
                backgroundColor: AppColours.primarycolor,
                textStyle: AppTextStyles.montserratButtonMedium.copyWith(
                  color: AppColours.backgroundcolor,
                ),
                onPressed: () {
                  Navigator.pop(context);
                  onOption1();
                },
              ),
              SizedBox(height: 12.h),
              AppCustomButton(
                size: Size(double.infinity, 48.h),
                text: option2Text,
                backgroundColor: AppColours.backgroundcolor,
                textStyle: AppTextStyles.montserratButtonMedium.copyWith(
                  color: AppColours.primarycolor,
                ),
                onPressed: () {
                  Navigator.pop(context);
                  onOption2();
                },
              ),
              SizedBox(height: 16.h),
            ],
          ),
        );
      },
    );
  }
}

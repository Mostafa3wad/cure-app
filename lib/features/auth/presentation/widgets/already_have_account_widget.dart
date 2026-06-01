import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/utils/app_strings.dart';
import 'package:cure_app/core/widgets/app_text_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AlreadyHaveAccountWidget extends StatelessWidget {
  const AlreadyHaveAccountWidget({super.key, this.onPressed});
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          AppStrings.alreadyHaveAccountString,
          style: AppTextStyles.montserratSmallCaptionMedium.copyWith(
            color: AppColours.naturalcolor,
          ),
        ),
        SizedBox(width: 8.w),
        AppTextButton(
          text: AppStrings.signInButton,
          onPressed: () {
            if (onPressed != null) {
              onPressed!();
            }
          },
          textStyle: AppTextStyles.montserratSmallCaptionMedium.copyWith(
            color: AppColours.primarycolor,
          ),
        ),
      ],
    );
  }
}

import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/core/utils/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Onboarding2Widget extends StatelessWidget {
  const Onboarding2Widget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(AppAssets.onboarding2, width: 305.w, height: 310.h),
        SizedBox(height: 75.h),
        Text(AppStrings.onboarding2Title, style: AppTextStyles.georgiaH3),
        SizedBox(height: 16.h),
        Text(
          AppStrings.onboarding2Subtitle,
          textAlign: TextAlign.center,
          style: AppTextStyles.montserratButtonMedium.copyWith(
            color: AppColours.textsecondarycolor,
          ),
        ),
      ],
    );
  }
}

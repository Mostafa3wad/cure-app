import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/core/utils/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Onboarding1Widget extends StatelessWidget {
  const Onboarding1Widget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(AppAssets.onboarding1, width: 338.w, height: 319.h),
        SizedBox(height: 75.h),
        Text(AppStrings.onboarding1Title, style: AppTextStyles.georgiaH3),
        SizedBox(height: 16.h),
        Text(
          AppStrings.onboarding1Subtitle,
          textAlign: TextAlign.center,
          style: AppTextStyles.montserratButtonMedium.copyWith(
            color: AppColours.textsecondarycolor,
          ),
        ),
      ],
    );
  }
}

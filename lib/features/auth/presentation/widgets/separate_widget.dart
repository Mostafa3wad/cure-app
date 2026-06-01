import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/utils/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SeparateWidget extends StatelessWidget {
  const SeparateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: Container(
            height: 1.h,
            decoration: const BoxDecoration(color: AppColours.bordercolor),
          ),
        ),
        SizedBox(width: 8.w),
        Text(
          AppStrings.orString,
          style: AppTextStyles.montserratButtonMedium.copyWith(
            color: AppColours.bordercolor,
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: Container(
            height: 1.h,
            decoration: const BoxDecoration(color: AppColours.bordercolor),
          ),
        ),
      ],
    );
  }
}

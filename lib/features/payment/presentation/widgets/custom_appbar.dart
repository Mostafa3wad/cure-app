import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAppbar extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final double width;
  const CustomAppbar({
    super.key,
    required this.text,
    this.onPressed,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: onPressed,
          icon: Icon(
            Icons.arrow_back_ios_new,
            weight: 15.5.sp,
            color: AppColours.blackColor,
          ),
        ),
        SizedBox(width: width.w),
        Text(
          text,
          style: AppTextStyles.georgiaH3.copyWith(color: AppColours.blackColor),
        ),
      ],
    );
  }
}

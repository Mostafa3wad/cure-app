import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class DoctorDetailItem extends StatelessWidget {
  const DoctorDetailItem({
    super.key,
    required this.title,
    required this.iconPath,
    required this.value,
  });
  final String title, iconPath, value;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.asset(iconPath, height: 21.h, width: 21.w),
        const SizedBox(height: 14),
        Text(value, style: AppTextStyles.interSemiBold),
        const SizedBox(height: 3),
        Text(
          title,
          style: AppTextStyles.montserratCaption.copyWith(
            color: AppColours.naturalcolor.shade700,
          ),
        ),
      ],
    );
  }
}

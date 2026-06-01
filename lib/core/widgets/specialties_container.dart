import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class SpecialistContainer extends StatelessWidget {
  const SpecialistContainer({
    super.key,
    required this.iconPath,
    required this.title,
    this.backgroundColor,
    this.borderColor,
    this.textColor,
    this.isSelected,
  });
  final String? iconPath, title;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? textColor;
  final bool? isSelected;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.white,
        border: Border.all(color: borderColor ?? AppColours.naturalcolor),
        borderRadius: BorderRadius.circular(14),
      ),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (iconPath != null && iconPath!.isNotEmpty)
            _buildIcon()
          else
            Icon(
              FontAwesomeIcons.stethoscope,
              size: 16.r,
              color: textColor ?? AppColours.textcolor,
            ),
          SizedBox(width: 8.w),
          Text(
            title!,
            style: AppTextStyles.montserratButton.copyWith(
              color: textColor ?? AppColours.naturalcolor.shade900,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIcon() {
    if (iconPath!.startsWith("http") || iconPath!.endsWith('.svg')) {
      return SvgPicture.asset(
        iconPath!,
        width: 16.r,
        height: 16.r,
        colorFilter: textColor != null
            ? ColorFilter.mode(textColor!, BlendMode.srcIn)
            : null,
      );
    } else {
      // For emoji or text icons
      return Text(
        iconPath!,
        style: TextStyle(
          fontSize: 16.sp,
          color: textColor ?? AppColours.textcolor,
        ),
      );
    }
  }
}

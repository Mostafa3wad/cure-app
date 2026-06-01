import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppCustomButton extends StatelessWidget {
  const AppCustomButton({
    super.key,
    this.onPressed,
    this.text,
    this.textStyle,
    required this.size,
    this.backgroundColor,
    this.borderColor,
    this.icon,
    this.borderRadius,
  });
  final Function()? onPressed;
  final String? text;
  final TextStyle? textStyle;
  final Size size;
  final Color? backgroundColor;
  final Color? borderColor;
  final Widget? icon;
  final BorderRadiusGeometry? borderRadius;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        if (onPressed != null) {
          onPressed!();
        }
      },
      style: ElevatedButton.styleFrom(
        fixedSize: size,
        backgroundColor: backgroundColor ?? AppColours.primarycolor,
        minimumSize: size,
        shape: RoundedRectangleBorder(
          borderRadius: borderRadius ?? BorderRadius.circular(12.r),
          side: BorderSide(color: borderColor ?? AppColours.primarycolor),
        ),
      ),
      child: icon == null
          ? Text(
              text ?? '',
              style:
                  textStyle ??
                  AppTextStyles.georgiaButton.copyWith(color: Colors.white),
            )
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                icon!,
                SizedBox(width: 8.w),
                Text(
                  text ?? '',
                  style: textStyle ?? AppTextStyles.montserratButtonMedium,
                ),
              ],
            ),
    );
  }
}

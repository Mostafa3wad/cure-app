import 'package:cure_app/core/theme/app_colours.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {
  final Icon? icon;
  final String title;
  final double? width;
  final double? height;
  final double? textsize;
  final Color? textcolor;
  final Color? buttoncolor;
  final Color? bordercolor;
  final void Function()? onPressed;

  const CustomButton({
    super.key,
    this.icon,
    required this.title,
    this.width,
    this.height,
    this.textcolor,
    this.textsize,
    this.buttoncolor,
    this.bordercolor,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? 380.w,
      height: height ?? 48.h,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(
            buttoncolor ?? const Color(0xFF0D6EFD),
          ),
          foregroundColor: WidgetStateProperty.all(textcolor ?? Colors.white),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(9.r),
              side: BorderSide(
                color: bordercolor ?? AppColours.backgroundcolor,
              ),
            ),
          ),
          elevation: WidgetStateProperty.all(0),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: textcolor ?? Colors.white,
            fontSize: textsize ?? 14.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

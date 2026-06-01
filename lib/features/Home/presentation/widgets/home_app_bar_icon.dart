import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeAppBarIcon extends StatelessWidget {
  const HomeAppBarIcon({super.key, this.externalIcon, this.onPressed});
  final String? externalIcon;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return IconButton(
      style: IconButton.styleFrom(
        backgroundColor: Colors.white,
        padding: EdgeInsets.all(8.r),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(11.r),
        ),
        shadowColor: Colors.grey.withValues(alpha: 0.3),
        elevation: 2,
      ),
      onPressed: onPressed,
      icon: Image.asset(externalIcon!, height: 16.h, width: 16.w),
    );
  }
}

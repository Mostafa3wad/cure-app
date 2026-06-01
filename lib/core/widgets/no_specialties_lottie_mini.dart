import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class NoSpecialtiesFoundMini extends StatelessWidget {
  const NoSpecialtiesFoundMini({
    super.key,
    this.onRetry,
    this.title,
    this.message,
  });

  final VoidCallback? onRetry;
  final String? title, message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Lottie.asset(AppAssets.notFound, width: 100.w, height: 100.h),
            SizedBox(width: 12.h),
            Text(
              title ?? "No Data Found",
              style: AppTextStyles.montserratButtonMedium.copyWith(
                fontSize: 18.sp,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 8.h),
          ],
        ),
      ),
    );
  }
}

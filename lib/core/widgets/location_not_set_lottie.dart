import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class LocationNotSetLottie extends StatelessWidget {
  const LocationNotSetLottie({super.key, this.onSetLocation});

  final VoidCallback? onSetLocation;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 50.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Lottie.asset(
              AppAssets.locationPin, // 👈 اعملي أسم الأنيماشن عندك
              width: 120.w,
              height: 120.h,
            ),
            SizedBox(height: 12.h),

            Text(
              "Location Not Set",
              style: AppTextStyles.montserratButtonMedium.copyWith(
                fontSize: 18.sp,
                color: Colors.black87,
              ),
            ),

            SizedBox(height: 8.h),

            Text(
              "Please set your location to continue using this feature.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14.sp, color: Colors.grey.shade600),
            ),

            if (onSetLocation != null) ...[
              SizedBox(height: 22.h),
              ElevatedButton.icon(
                onPressed: onSetLocation,
                icon: const Icon(Icons.location_on, color: Colors.white),
                label: const Text(
                  "Set Location",
                  style: TextStyle(color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  padding: EdgeInsets.symmetric(
                    horizontal: 28.w,
                    vertical: 12.h,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

import 'package:cure_app/core/theme/app_colours.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class DoctorDetailsNavBarShimmer extends StatelessWidget {
  const DoctorDetailsNavBarShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              blurRadius: 10,
              offset: const Offset(0, 1),
              color: Colors.black.withAlpha((0.16 * 255).round()),
            ),
          ],
        ),
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 💰 Price Row Shimmer
            Row(
              children: [
                _buildShimmerBox(width: 50.w, height: 16.h), // "Price"
                SizedBox(width: 8.w),
                _buildShimmerBox(width: 40.w, height: 12.h), // "/hour"
                const Spacer(),
                _buildShimmerBox(width: 60.w, height: 18.h), // "350$"
              ],
            ),

            SizedBox(height: 15.h),

            // 🩺 Button Shimmer
            Shimmer.fromColors(
              baseColor: AppColours.bordercolor.withAlpha((0.3 * 255).round()),
              highlightColor: Colors.white.withAlpha((0.6 * 255).round()),
              child: Container(
                width: double.infinity,
                height: 44.h,
                decoration: BoxDecoration(
                  color: AppColours.bordercolor,
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 Reusable shimmer builder for text placeholders
  Widget _buildShimmerBox({required double width, required double height}) {
    return Shimmer.fromColors(
      baseColor: AppColours.bordercolor.withAlpha((0.3 * 255).round()),
      highlightColor: Colors.white.withAlpha((0.6 * 255).round()),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: AppColours.bordercolor,
          borderRadius: BorderRadius.circular(4.r),
        ),
      ),
    );
  }
}

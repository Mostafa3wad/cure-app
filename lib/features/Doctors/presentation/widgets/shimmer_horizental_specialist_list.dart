import 'package:cure_app/core/theme/app_colours.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerHorizontalSpecialistsList extends StatelessWidget {
  const ShimmerHorizontalSpecialistsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColours.bordercolor.withAlpha((255 * 0.3).round()),
      highlightColor: Colors.white.withAlpha((255 * 0.6).round()),
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemCount: 5,
        itemBuilder: (context, index) {
          return Container(
            width: 150.w,
            height: 40.h,
            decoration: BoxDecoration(
              color: AppColours.bordercolor.withAlpha((255 * 0.1).round()),
              border: Border.all(color: AppColours.naturalcolor),
              borderRadius: BorderRadius.circular(14),
            ),
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 24.w,
                  height: 24.w,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                SizedBox(width: 8.w),
                Container(
                  width: 60.w,
                  height: 12.h,
                  color: Colors.grey.shade300,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colours.dart';

class EmptyBookings extends StatelessWidget {
  const EmptyBookings({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 🖼️ Illustration or Icon
            Icon(
              Icons.calendar_today_outlined,
              size: 100.sp,
              color: Colors.grey.shade400,
            ),
            SizedBox(height: 20.h),

            // 📝 Title
            Text(
              "No Bookings Today",
              style: AppTextStyles.montserratH3Medium.copyWith(
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 10.h),

            // 💬 Subtitle / Description
            Text(
              "You haven’t made any bookings yet.\nBook your first appointment now!",
              textAlign: TextAlign.center,
              style: AppTextStyles.montserratButton.copyWith(
                color: AppColours.naturalcolor.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

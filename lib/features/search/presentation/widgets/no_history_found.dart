import 'package:cure_app/core/theme/app_colours.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NoHistoryFoundWidget extends StatelessWidget {
  const NoHistoryFoundWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.history,
              size: 90,
              color: AppColours.naturalcolor.withAlpha((255 * 0.7).round()),
            ),
            const SizedBox(height: 16),
            Text(
              "No History found",
              style: TextStyle(
                fontSize: 18.sp,
                color: AppColours.naturalcolor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

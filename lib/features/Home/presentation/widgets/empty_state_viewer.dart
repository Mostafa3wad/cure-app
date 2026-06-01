import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EmptyStateViewer extends StatelessWidget {
  const EmptyStateViewer({
    super.key,
    required this.title,
    this.subtitle,
    this.iconPath,
    this.onRefresh,
  });

  final String title;
  final String? subtitle;
  final String? iconPath;
  final VoidCallback? onRefresh;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 🪶 Icon
            if (iconPath != null)
              const Icon(Icons.new_releases_rounded)
            else
              Icon(
                Icons.inbox_rounded,
                size: 100.sp,
                color: Colors.blueGrey.shade300,
              ),

            SizedBox(height: 20.h),

            // 🌿 Title
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: Colors.blueGrey.shade700,
              ),
            ),

            // 🌤 Subtitle (optional)
            if (subtitle != null) ...[
              SizedBox(height: 8.h),
              Text(
                subtitle!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.blueGrey.shade400,
                ),
              ),
            ],

            // 🔁 Optional Refresh Button
            if (onRefresh != null) ...[
              SizedBox(height: 20.h),
              ElevatedButton.icon(
                onPressed: onRefresh,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 12.h,
                  ),
                ),
                icon: const Icon(Icons.refresh, color: Colors.white),
                label: const Text(
                  "Refresh",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

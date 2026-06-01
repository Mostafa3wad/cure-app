import 'package:cure_app/core/theme/app_colours.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DoctorCardShimmer extends StatelessWidget {
  const DoctorCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: 0.5,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: AppColours.bordercolor),
        ),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                width: 89.w,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(15),
                    bottomLeft: Radius.circular(15),
                  ),
                  color: Colors.grey[300],
                ),
              ),
              SizedBox(width: 10.w),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 120.w,
                      height: 16.h,
                      color: Colors.grey[300],
                    ),
                    const SizedBox(height: 4),
                    Container(
                      width: 150.w,
                      height: 14.h,
                      color: Colors.grey[300],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Container(
                          width: 25.r,
                          height: 25.r,
                          color: Colors.grey[300],
                        ),
                        const SizedBox(width: 6),
                        Container(
                          width: 30.w,
                          height: 14.h,
                          color: Colors.grey[300],
                        ),
                        const SizedBox(width: 18),
                        Container(
                          width: 20.r,
                          height: 20.r,
                          color: Colors.grey[300],
                        ),
                        const SizedBox(width: 10),
                        Container(
                          width: 100.w,
                          height: 14.h,
                          color: Colors.grey[300],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.all(8),
                width: 24.w,
                height: 24.h,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

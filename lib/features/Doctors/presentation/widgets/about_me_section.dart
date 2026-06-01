import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_details_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:readmore/readmore.dart';
import 'package:shimmer/shimmer.dart';

class AboutMeSection extends StatelessWidget {
  const AboutMeSection({super.key, required this.doctor});
  final DoctorDetailsEntity doctor;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "About me",
          style: AppTextStyles.georgiaSubheading.copyWith(color: Colors.black),
        ),
        const SizedBox(height: 10),

        ReadMoreText(
          doctor.about ??
              'Dr. Jessica Turner, a board-certified Pulmonologist with over 8 years of experience in diagnosing and treating a wide range of respiratory and ',
          trimMode: TrimMode.Line,
          colorClickableText: AppColours.primarycolor,
          trimCollapsedText: 'Read more',
          style: AppTextStyles.montserratCaption.copyWith(
            color: AppColours.naturalcolor.shade700,
          ),
          trimExpandedText: 'Read less',
          moreStyle: AppTextStyles.montserratCaption.copyWith(
            color: AppColours.primarycolor,
          ),
        ),
      ],
    );
  }
}

class AboutMeSectionShimmer extends StatelessWidget {
  const AboutMeSectionShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColours.bordercolor.withAlpha((0.3 * 255).round()),
      highlightColor: Colors.white.withAlpha((0.6 * 255).round()),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title placeholder ("About me")
          Container(
            height: 16.h,
            width: 100.w,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8.r),
            ),
          ),
          SizedBox(height: 10.h),

          // Paragraph lines shimmer
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 10.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
              SizedBox(height: 6.h),
              Container(
                height: 10.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
              SizedBox(height: 6.h),
              Container(
                height: 10.h,
                width: 220.w,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

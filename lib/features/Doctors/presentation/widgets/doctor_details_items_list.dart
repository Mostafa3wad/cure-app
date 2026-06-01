import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_details_entity.dart';
import 'package:cure_app/features/Doctors/presentation/widgets/doctor_details_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class DoctorDetailsItemsList extends StatelessWidget {
  const DoctorDetailsItemsList({super.key, required this.doctor});
  final DoctorDetailsEntity doctor;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: DoctorDetailItem(
            title: "patients",
            value: doctor.bookingCount.toString(),
            iconPath: AppAssets.iconsPatientsNumberIcon,
          ),
        ),
        Expanded(
          child: DoctorDetailItem(
            title: "experience",
            value: doctor.experienceYears.toString(),
            iconPath: AppAssets.iconsExperienceNumber,
          ),
        ),
        Expanded(
          child: DoctorDetailItem(
            title: "rating",
            value: doctor.rating.toString(),
            iconPath: AppAssets.iconsRatingStar,
          ),
        ),
        Expanded(
          child: DoctorDetailItem(
            title: "reviews",
            value: doctor.reviewsCount.toString(),
            iconPath: AppAssets.iconsReviewsIcon,
          ),
        ),
      ],
    );
  }
}

class DoctorDetailsItemsListShimmer extends StatelessWidget {
  const DoctorDetailsItemsListShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColours.bordercolor.withAlpha((0.3 * 255).round()),
      highlightColor: Colors.white.withAlpha((0.6 * 255).round()),
      child: Row(
        children: List.generate(3, (index) {
          return const Expanded(child: _DoctorDetailItemShimmer());
        }),
      ),
    );
  }
}

class _DoctorDetailItemShimmer extends StatelessWidget {
  const _DoctorDetailItemShimmer();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Circle icon placeholder
        Container(
          height: 21.h,
          width: 21.w,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
          ),
        ),
        SizedBox(height: 14.h),
        // Value text placeholder
        Container(
          height: 12.h,
          width: 40.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            color: Colors.white,
          ),
        ),
        SizedBox(height: 6.h),
        // Title text placeholder
        Container(
          height: 10.h,
          width: 35.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}

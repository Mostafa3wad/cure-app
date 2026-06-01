import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/features/Doctors/domain/entities/review_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

class UserReview extends StatelessWidget {
  const UserReview({super.key, required this.reviewEntity});
  final ReviewEntity reviewEntity;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(width: 1.3, color: AppColours.naturalcolor.shade50),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.grey,
                backgroundImage: const AssetImage(AppAssets.imagesDoctorImageTest),
                radius: (62.r) / 2,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      reviewEntity.patientName ?? "Nabila Reyna",
                      style: AppTextStyles.georgiaButton.copyWith(
                        color: AppColours.textcolor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      formatCreatedAt(reviewEntity.createdAt),
                      style: AppTextStyles.montserratCaptionMedium.copyWith(
                        color: AppColours.naturalcolor.shade900,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xffF9E000).withAlpha((0.1 * 255).round()),
                  borderRadius: BorderRadius.circular(6.r),
                ),
                padding: const EdgeInsets.all(6),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset(
                      AppAssets.iconsReviewAndRatingIcon,
                      height: 20.h,
                      width: 20.w,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      reviewEntity.rating.toString(),
                      style: AppTextStyles.interSemiBold.copyWith(
                        fontSize: 16.sp,
                        color: const Color(0xffF9E000),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            reviewEntity.comment ??
                "Excellent service! Dr. Jessica Turner was attentive and thorough. The clinic was clean, and the staff were friendly. Highly recommend for in-person care!",
            maxLines: 10,
            style: AppTextStyles.montserratButtonMedium.copyWith(
              color: const Color(0xff555B6C),
            ),
          ),
        ],
      ),
    );
  }

  String formatCreatedAt(String? createdAt) {
    // Handle null or default uninitialized date
    if (createdAt == null || createdAt == "0001-01-01T00:00:00") {
      return "Date information not available";
    }

    try {
      final dateTime = DateTime.parse(createdAt);
      return DateFormat('MMMM dd, yyyy • hh:mm a').format(dateTime);
    } catch (e) {
      // Handle cases where parsing fails or format is unknown
      return "Unable to determine date";
    }
  }
}

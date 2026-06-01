import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/core/widgets/favorite_icon_bloc_consumer.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_details_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class DoctorInfoCard extends StatelessWidget {
  const DoctorInfoCard({
    super.key,
    required this.doctor,
    required this.isFavorite,
  });
  final DoctorDetailsEntity doctor;
  final bool isFavorite;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  doctor.fullName ?? "Dr. Jessica Turner",
                  style: AppTextStyles.georgiaSubheading.copyWith(
                    color: AppColours.textcolor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  doctor.specialities?[0] ?? "Monologist",
                  style: AppTextStyles.montserratCaption.copyWith(
                    color: AppColours.naturalcolor.shade700,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Container(
              height: 40.h,
              width: 40.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColours.naturalcolor.shade50),
              ),
              child: Center(
                child: FavoriteIconBlocConsumer(
                  doctor: doctor,
                  isFavorite: isFavorite,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Image.asset(
              AppAssets.iconsAppBarLocationIcon,
              color: AppColours.primarycolor,
              height: 18.h,
            ),
            const SizedBox(width: 4),
            Text(
              doctor.address ?? "129,El-Nasr Street, Cairo ",
              style: AppTextStyles.montserratCaption.copyWith(
                color: AppColours.naturalcolor.shade700,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class DoctorInfoCardShimmer extends StatelessWidget {
  const DoctorInfoCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColours.bordercolor.withAlpha((0.3 * 255).round()),
      highlightColor: Colors.white.withAlpha((0.6 * 255).round()),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // Name and specialty shimmer blocks
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 150.w,
                    height: 16.h,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Container(
                    width: 100.w,
                    height: 12.h,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              // Favorite icon placeholder
              Container(
                height: 40.h,
                width: 40.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white),
                  color: Colors.white,
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Row(
            children: [
              // Location icon shimmer
              Container(
                height: 18.h,
                width: 18.w,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
              ),
              SizedBox(width: 6.w),
              // Address line shimmer
              Container(
                width: 180.w,
                height: 12.h,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

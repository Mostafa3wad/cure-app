import 'package:cure_app/core/network/dio_service.dart';
import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_details_entity.dart';
import 'package:cure_app/features/Doctors/domain/entities/review_entity.dart';
import 'package:cure_app/features/review/data/repo_impl/review_repo_impl.dart';
import 'package:cure_app/features/review/domain/use%20cases/add_review_use_case.dart';
import 'package:cure_app/features/review/domain/use%20cases/delete_review_use_case.dart';
import 'package:cure_app/features/review/domain/use%20cases/edit_review_use_case.dart';
import 'package:cure_app/features/review/presentation/pages/review_page.dart';
import 'package:cure_app/features/review/presentation/view%20model/Reviews%20Cubit/reviews_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shimmer/shimmer.dart';

class ReviewsAndRatingSection extends StatefulWidget {
  const ReviewsAndRatingSection({
    super.key,
    required this.doctor,
    required this.reviews,
  });
  final DoctorDetailsEntity doctor;
  final ValueNotifier<List<ReviewEntity>?> reviews;
  @override
  State<ReviewsAndRatingSection> createState() =>
      _ReviewsAndRatingSectionState();
}

class _ReviewsAndRatingSectionState extends State<ReviewsAndRatingSection> {
  @override
  void initState() {
    widget.reviews.value = widget.doctor.reviews;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              "Reviews and Rating",
              style: AppTextStyles.georgiaSubheading.copyWith(
                color: Colors.black,
              ),
            ),
            const Spacer(),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(AppAssets.iconsEditIcon),
                const SizedBox(width: 5),
                TextButton(
                  style: TextButton.styleFrom(padding: EdgeInsets.zero),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) {
                          return BlocProvider(
                            create: (context) => ReviewsCubit(
                              AddReviewUseCase(
                                repo: ReviewRepoImpl(dioService: DioService()),
                              ),
                              EditReviewUseCase(
                                repo: ReviewRepoImpl(dioService: DioService()),
                              ),
                              DeleteReviewUseCase(
                                repo: ReviewRepoImpl(dioService: DioService()),
                              ),
                            ),
                            child: ReviewPage(
                              doctor: widget.doctor,
                              reviews: widget.reviews,
                            ),
                          );
                        },
                      ),
                    );
                  },
                  child: Text(
                    "add review",
                    style: AppTextStyles.montserratCaption.copyWith(
                      color: AppColours.primarycolor,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 24),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: [
              Text(
                "${widget.doctor.rating}/5",
                style: AppTextStyles.georgiaH1.copyWith(
                  color: AppColours.textcolor,
                ),
              ),
              const Spacer(),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: RatingBar.builder(
                        itemSize: 20.r,
                        ignoreGestures: true,
                        initialRating: widget.doctor.rating?.toDouble() ?? 0,
                        minRating: 1,
                        allowHalfRating: true,
                        itemBuilder: (context, _) => SvgPicture.asset(
                          AppAssets.iconsReviewAndRatingIcon,
                        ),
                        onRatingUpdate: (rating) {},
                      ),
                    ),
                    const SizedBox(height: 8),
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          "${widget.doctor.reviewsCount} Reviews",
                          style: AppTextStyles.montserratButtonMedium.copyWith(
                            color: AppColours.naturalcolor.shade700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}

class ReviewsAndRatingSectionShimmer extends StatelessWidget {
  const ReviewsAndRatingSectionShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColours.bordercolor.withAlpha((0.3 * 255).round()),
      highlightColor: Colors.white.withAlpha((0.6 * 255).round()),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🧾 Header
          Row(
            children: [
              Container(height: 20.h, width: 160.w, color: Colors.grey[300]),
              const Spacer(),
              Row(
                children: [
                  Container(
                    height: 18.h,
                    width: 18.h,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  SizedBox(width: 6.w),
                  Container(height: 16.h, width: 60.w, color: Colors.grey[300]),
                ],
              ),
            ],
          ),

          SizedBox(height: 24.h),

          // ⭐ Rating row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                Container(height: 40.h, width: 50.w, color: Colors.grey[300]),
                const Spacer(),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // 5 gray star placeholders
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          5,
                          (index) => Padding(
                            padding: EdgeInsets.symmetric(horizontal: 3.w),
                            child: Container(
                              height: 20.h,
                              width: 20.h,
                              decoration: BoxDecoration(
                                color: Colors.grey[300],
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Container(
                        height: 14.h,
                        width: 90.w,
                        color: Colors.grey[300],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 24.h),
        ],
      ),
    );
  }
}

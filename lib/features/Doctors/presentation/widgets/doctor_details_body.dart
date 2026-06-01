import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/core/widgets/lottie_error.dart';
import 'package:cure_app/features/Doctors/domain/entities/review_entity.dart';
import 'package:cure_app/features/Doctors/presentation/view%20model/Doctors%20Cubit/doctors_cubit.dart';
import 'package:cure_app/features/Doctors/presentation/widgets/about_me_section.dart';
import 'package:cure_app/features/Doctors/presentation/widgets/doctor_details_items_list.dart';
import 'package:cure_app/features/Doctors/presentation/widgets/doctor_info_card.dart';
import 'package:cure_app/features/Doctors/presentation/widgets/doctor_verified_image.dart';
import 'package:cure_app/features/Doctors/presentation/widgets/reviews_and_rating_section.dart';
import 'package:cure_app/features/Doctors/presentation/widgets/user_review.dart';
import 'package:cure_app/features/Doctors/presentation/widgets/user_review_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DoctorDetailsBody extends StatefulWidget {
  const DoctorDetailsBody({
    super.key,
    required this.doctorID,
    required this.isFavorite,
  });
  final int doctorID;
  final bool isFavorite;

  @override
  State<DoctorDetailsBody> createState() => _DoctorDetailsBodyState();
}

class _DoctorDetailsBodyState extends State<DoctorDetailsBody> {
  ValueNotifier<List<ReviewEntity>?> reviews = ValueNotifier(null);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DoctorsCubit, DoctorsState>(
      buildWhen: (previous, current) =>
          current is GetDoctorDetailsFailure ||
          current is GetDoctorDetailsLoading ||
          current is GetDoctorDetailsSuccess,

      builder: (context, state) {
        return (state is GetDoctorDetailsFailure)
            ? Expanded(
                child: LottieErrorLarge(
                  title: state.message,
                  lottieImage: AppAssets.failed,
                ),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      state is GetDoctorDetailsSuccess
                          ? DoctorVerifiedImage(doctor: state.doctor)
                          : state is GetDoctorDetailsFailure
                          ? LottieErrorMini(
                              title: state.message,
                              lottieImage: AppAssets.failed,
                            )
                          : const DoctorVerifiedImageShimmer(),
                      const SizedBox(width: 16),
                      Expanded(
                        child: state is GetDoctorDetailsSuccess
                            ? DoctorInfoCard(
                                doctor: state.doctor,
                                isFavorite: widget.isFavorite,
                              )
                            : state is GetDoctorDetailsFailure
                            ? LottieErrorMini(
                                title: state.message,
                                lottieImage: AppAssets.failed,
                              )
                            : const DoctorInfoCardShimmer(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: CustomScrollView(
                      slivers: [
                        SliverToBoxAdapter(
                          child: (state is GetDoctorDetailsSuccess)
                              ? DoctorDetailsItemsList(doctor: state.doctor)
                              : (state is GetDoctorDetailsFailure)
                              ? LottieErrorMini(
                                  title: state.message,
                                  lottieImage: AppAssets.failed,
                                )
                              : const DoctorDetailsItemsListShimmer(),
                        ),
                        const SliverToBoxAdapter(child: SizedBox(height: 24)),
                        SliverToBoxAdapter(
                          child: (state is GetDoctorDetailsSuccess)
                              ? AboutMeSection(doctor: state.doctor)
                              : (state is GetDoctorDetailsFailure)
                              ? LottieErrorMini(
                                  title: state.message,
                                  lottieImage: AppAssets.failed,
                                )
                              : const AboutMeSectionShimmer(),
                        ),
                        const SliverToBoxAdapter(child: SizedBox(height: 24)),

                        SliverToBoxAdapter(
                          child: (state is GetDoctorDetailsSuccess)
                              ? ReviewsAndRatingSection(
                                  doctor: state.doctor,
                                  reviews: reviews,
                                )
                              : (state is GetDoctorDetailsFailure)
                              ? LottieErrorMini(
                                  title: state.message,
                                  lottieImage: AppAssets.failed,
                                )
                              : const ReviewsAndRatingSectionShimmer(),
                        ),

                        ValueListenableBuilder(
                          valueListenable: reviews,
                          builder: (context, value, child) {
                            if (state is GetDoctorDetailsSuccess) {
                              if (value!.isNotEmpty) {
                                return SliverList.separated(
                                  separatorBuilder: (context, index) =>
                                      const SizedBox(height: 16),
                                  itemCount: value.length,
                                  itemBuilder: (context, index) {
                                    return Column(
                                      children: [
                                        UserReview(reviewEntity: value[index]),
                                        if (index == value.length - 1)
                                          const SizedBox(height: 16),
                                      ],
                                    );
                                  },
                                );
                              } else {
                                return const SliverFillRemaining(
                                  hasScrollBody: false,
                                  child: NoDataFoundLottie(),
                                );
                              }
                            } else {
                              return state is GetDoctorDetailsFailure
                                  ? SliverFillRemaining(
                                      hasScrollBody: false,
                                      child: LottieErrorLarge(
                                        title: state.message,
                                        lottieImage: AppAssets.failed,
                                      ),
                                    )
                                  : SliverList.separated(
                                      separatorBuilder: (context, index) =>
                                          const SizedBox(height: 16),
                                      itemCount: 4,
                                      itemBuilder: (context, index) {
                                        return Column(
                                          children: [
                                            const UserReviewShimmer(),
                                            if (index == 4)
                                              const SizedBox(height: 16),
                                          ],
                                        );
                                      },
                                    );
                            }
                          },
                        ),

                        // (state is GetDoctorDetailsSuccess &&
                        //         (state.doctor.reviews != null &&
                        //             state.doctor.reviews!.isNotEmpty))
                        //     ? SliverList.separated(
                        //         separatorBuilder: (context, index) =>
                        //             const SizedBox(height: 16),
                        //         itemCount: state.doctor.reviews!.length,
                        //         itemBuilder: (context, index) {
                        //           return Column(
                        //             children: [
                        //               UserReview(
                        //                 reviewEntity:
                        //                     state.doctor.reviews![index],
                        //               ),
                        //               if (index ==
                        //                   state.doctor.reviews!.length - 1)
                        //                 const SizedBox(height: 16),
                        //             ],
                        //           );
                        //         },
                        //       )
                        //     : (state is GetDoctorDetailsSuccess &&
                        //           (state.doctor.reviews != null &&
                        //               state.doctor.reviews!.isEmpty))
                        //     ? const SliverFillRemaining(
                        //         hasScrollBody: false,
                        //         child: NoDataFoundLottie(),
                        //       )
                        //     : state is GetDoctorDetailsFailure
                        //     ? SliverFillRemaining(
                        //         hasScrollBody: false,
                        //         child: LottieErrorLarge(
                        //           title: state.message,
                        //           lottieImage: AppAssets.failed,
                        //         ),
                        //       )
                        //     : SliverList.separated(
                        //         separatorBuilder: (context, index) =>
                        //             const SizedBox(height: 16),
                        //         itemCount: 4,
                        //         itemBuilder: (context, index) {
                        //           return Column(
                        //             children: [
                        //               const UserReviewShimmer(),
                        //               if (index == 4)
                        //                 const SizedBox(height: 16),
                        //             ],
                        //           );
                        //         },
                        //       ),
                      ],
                    ),
                  ),
                ],
              );
      },
    );
  }
}

// class MiniErrorViewer extends StatelessWidget {
//   const MiniErrorViewer({
//     super.key,
//     required this.title,
//     required this.lottieImage,
//     this.onRetry,
//   });

//   final String title;
//   final String lottieImage;
//   final VoidCallback? onRetry;

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.all(10.w),
//       decoration: BoxDecoration(
//         color: Colors.red.shade50,
//         borderRadius: BorderRadius.circular(12.r),
//         border: Border.all(
//           color: AppColours.primarycolor.withValues(alpha: 0.2),
//         ),
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           // 🔸 Small Lottie icon
//           Lottie.asset(lottieImage, width: 45.w, height: 45.h, repeat: true),

//           SizedBox(width: 10.w),

//           // 🔸 Texts & retry
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: AppTextStyles.montserratCaption.copyWith(
//                     color: AppColours.primarycolor,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//                 if (onRetry != null)
//                   TextButton(
//                     style: TextButton.styleFrom(
//                       padding: EdgeInsets.zero,
//                       minimumSize: Size.zero,
//                       tapTargetSize: MaterialTapTargetSize.shrinkWrap,
//                     ),
//                     onPressed: onRetry,
//                     child: Text(
//                       "Retry",
//                       style: TextStyle(
//                         color: AppColours.primarycolor,
//                         fontSize: 13.sp,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

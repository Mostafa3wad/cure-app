import 'package:cached_network_image/cached_network_image.dart';
import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/core/widgets/favorite_icon_bloc_consumer.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_details_entity.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_enitiy.dart';
import 'package:cure_app/features/Doctors/presentation/pages/doctor_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class DoctorCard extends StatelessWidget {
  const DoctorCard({
    super.key,
    required this.isFavorite,
    this.doctor,
    this.searchController,
  });
  final bool isFavorite;
  final DoctorEntity? doctor;
  final TextEditingController? searchController;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      onTap: () {
        //searchController?.text = '';
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) {
              return DoctorDetails(
                doctorID: doctor!.id!,
                isFavorite: isFavorite,
              );
            },
          ),
        );
      },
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
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(15),
                    bottomLeft: Radius.circular(15),
                  ),
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: AssetImage(AppAssets.pfpPlaceholder),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: const BorderRadiusGeometry.only(
                    topLeft: Radius.circular(15),
                    bottomLeft: Radius.circular(15),
                  ),
                  child: doctor?.imgUrl == null
                      ? null
                      : CachedNetworkImage(
                          imageUrl: doctor?.imgUrl ?? "",
                          width: 70.w,
                          height: 70.h,
                          fit: BoxFit.cover,
                          errorWidget: (context, url, error) =>
                              const SizedBox(),
                          placeholder: (context, url) =>
                              LoadingAnimationWidget.threeArchedCircle(
                                color: Colors.white,
                                size: 25,
                              ),
                        ),
                ),
              ),
              SizedBox(width: 10.w),
              Flexible(
                child: FittedBox(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  doctor?.fullName ?? "Robert Johnson",
                                  style: AppTextStyles.georgiaButton.copyWith(
                                    color: Colors.black,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Flexible(
                                  child: FittedBox(
                                    child: Text(
                                      doctor?.specialistTitle ??
                                          "Orthopedic | El-Nasr Hospital",
                                      maxLines: 1,
                                      style: AppTextStyles.montserratCaption
                                          .copyWith(
                                            color: AppColours
                                                .naturalcolor
                                                .shade700,
                                          ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(
                              Icons.star_rate_rounded,
                              color: const Color(0xffF9E000),
                              size: 25.r,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              doctor?.rating.toString() ?? "4.8",
                              style: AppTextStyles.montserratCaptionMedium
                                  .copyWith(color: AppColours.textcolor),
                            ),
                            const SizedBox(width: 18),
                            SvgPicture.asset(AppAssets.iconsClockIcon),
                            const SizedBox(width: 10),
                            Text(
                              '${doctor?.startDate ?? "9:30am"} - ${doctor?.endDate ?? "8:00pm"}',
                              style: AppTextStyles.montserratCaptionMedium
                                  .copyWith(color: AppColours.textcolor),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              FavoriteIconBlocConsumer(
                doctor: DoctorDetailsEntity(
                  id: doctor!.id,
                  fullName: doctor!.fullName,
                  email: "",
                  phoneNumber: "",
                  address: doctor!.address,
                  about: doctor!.about,
                  rating: doctor!.rating,
                  pricePerHour: doctor!.price,
                  experienceYears: 1,
                  imgUrl: doctor!.imgUrl,
                  userId: "",
                  reviewsCount: 10,
                  specialities: [doctor!.specialistTitle!],
                  licenses: [],
                  latitude: 20,
                  langtude: 30,
                  bookingCount: 10,
                  availableSlots: [],
                  reviews: [],
                ),
                isFavorite: isFavorite,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

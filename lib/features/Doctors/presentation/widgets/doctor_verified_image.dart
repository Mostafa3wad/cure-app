import 'package:cached_network_image/cached_network_image.dart';
import 'package:cure_app/core/network/api_endpoints.dart';
import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_details_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shimmer/shimmer.dart';

class DoctorVerifiedImage extends StatelessWidget {
  const DoctorVerifiedImage({super.key, this.doctor});
  final DoctorDetailsEntity? doctor;
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        Container(
          height: 100.h,
          width: 100.w,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [AppColours.primarycolor, Colors.white, Colors.white],
              begin: Alignment.bottomRight,
              end: Alignment.topLeft,
            ),
          ),
          child: Center(
            child: CircleAvatar(
              radius: (95.r) / 2,
              backgroundColor: AppColours.naturalcolor[100],
              backgroundImage: const AssetImage('assets/icons/person.png'),
              child: doctor!.imgUrl != null
                  ? ClipOval(
                      child: CachedNetworkImage(
                        errorWidget: (context, url, error) {
                          return Icon(
                            Icons.person,
                            size: 70.r,
                            color: Colors.transparent,
                          );
                        },
                        imageUrl: '${ApiEndpoints.baseUrl}${doctor!.imgUrl}',
                        fit: BoxFit.cover,
                        height: 100.h,
                        width: 100.w,
                      ),
                    )
                  : Container(),
            ),
          ),
        ),

        Positioned(
          right: 2.w,
          bottom: 15.h,
          child: SvgPicture.asset(AppAssets.iconsVerifiedBadge),
        ),
      ],
    );
  }
}

class DoctorVerifiedImageShimmer extends StatelessWidget {
  const DoctorVerifiedImageShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColours.bordercolor.withAlpha((0.3 * 255).round()),
      highlightColor: Colors.white.withAlpha((0.6 * 255).round()),
      child: Container(
        width: 95.w,
        height: 95.h,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

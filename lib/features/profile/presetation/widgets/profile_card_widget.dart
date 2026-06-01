import 'package:cached_network_image/cached_network_image.dart';
import 'package:cure_app/core/network/api_endpoints.dart';
import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileCardWidget extends StatelessWidget {
  const ProfileCardWidget({super.key, this.name, this.address, this.imageUrl});
  final String? name;
  final String? address;
  final String? imageUrl;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      height: 76.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColours.backgroundsecondarycolor,
        borderRadius: BorderRadius.all(Radius.circular(8.r)),
      ),
      child: Row(
        children: [
          ClipOval(
            child: CachedNetworkImage(
              imageUrl: Uri.parse(
                ApiEndpoints.baseUrl,
              ).resolve(imageUrl ?? '').toString(),
              width: 60.w,
              height: 60.h,
              fit: BoxFit.cover,
              errorWidget: (context, url, error) =>
                  Image.asset(AppAssets.pfpPlaceholder, height: 60.h, width: 60.w),
              placeholder: (context, url) => Container(
                color: AppColours.bordercolor,
                height: 60.h,
                width: 60.w,
                child: const Center(
                  child: CircularProgressIndicator(
                    color: AppColours.primarycolor,
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppColours.primarycolor,
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: 8.5.w),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name ?? '',
                  style: AppTextStyles.georgiaSubheading,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Row(
                  children: [
                    Image.asset(
                      AppAssets.iconsAppBarLocationIcon,
                      height: 16.h,
                      width: 16.w,
                    ),
                    Expanded(
                      child: Text(
                        address ?? 'Address',
                        style: AppTextStyles.montserratSmallCaption.copyWith(
                          color: AppColours.textsecondarycolor,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Icon(
            Icons.arrow_forward_ios,
            size: 16.w,
            color: AppColours.naturalcolor,
          ),
        ],
      ),
    );
  }
}

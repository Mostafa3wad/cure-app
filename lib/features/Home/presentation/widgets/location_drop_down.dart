import 'package:cure_app/core/constants/route_names.dart';
import 'package:cure_app/core/di/injection_container.dart';
import 'package:cure_app/core/helpers/app_local_storage_helper.dart';
import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LocationDropDown extends StatefulWidget {
  const LocationDropDown({super.key});

  @override
  State<LocationDropDown> createState() => _LocationDropDownState();
}

class _LocationDropDownState extends State<LocationDropDown> {
  @override
  void initState() {
    super.initState();
    _loadLocation();
  }

  String? location;
  Future<void> _loadLocation() async {
    final user = sl<LocalStorageService>().getCachedUser();
    if (!mounted) {
      location = user!.address;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.sizeOf(context).width * 0.9,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          const BoxShadow(
            color: Colors.black26,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Your location",
            style: AppTextStyles.georgiaH3.copyWith(
              color: AppColours.textcolor,
            ),
          ),
          const Divider(height: 32),
          if (location != null)
            Row(
              children: [
                Image.asset(
                  AppAssets.iconsAppBarLocationIcon,
                  height: 24.h,
                  width: 24.w,
                  color: AppColours.primarycolor,
                ),
                const SizedBox(width: 8),
                Text(
                  location!,
                  style: AppTextStyles.montserratCaption.copyWith(
                    color: AppColours.primarycolor,
                  ),
                ),
              ],
            ),
          if (location != null) const SizedBox(height: 24),
          DottedBorder(
            options: const RoundedRectDottedBorderOptions(
              radius: Radius.circular(10),
              color: AppColours.primarycolor,
              dashPattern: [10, 5],
              padding: EdgeInsets.zero,
            ),
            child: SizedBox(
              height: 37.h,
              child: TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, RouteNames.map);
                },
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  fixedSize: Size(MediaQuery.sizeOf(context).width, 0),
                ),
                child: Text(
                  "Add Address",
                  style: AppTextStyles.montserratCaptionMedium.copyWith(
                    color: AppColours.primarycolor,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

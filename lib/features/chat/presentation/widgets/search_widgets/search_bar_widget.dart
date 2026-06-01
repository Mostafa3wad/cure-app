import 'package:cure_app/core/constants/route_names.dart';
import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SearchBarWidget extends StatelessWidget {
  const SearchBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, RouteNames.chatSearch),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        height: 48.h,
        decoration: BoxDecoration(
          color: AppColours.naturalcolor[50],
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8),
              child: SvgPicture.asset('assets/icons/search.svg'),
            ),
            Text(
              'Search for chat, doctor',
              style: AppTextStyles.montserratCaption.copyWith(
                color: AppColours.naturalcolor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

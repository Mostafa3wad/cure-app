import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({
    super.key,
    required this.pageController,
    required this.currentIndex,
  });
  final int currentIndex;
  final PageController pageController;

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      showSelectedLabels: false,
      showUnselectedLabels: false,
      currentIndex: currentIndex,
      backgroundColor: Colors.white,
      onTap: (index) {
        pageController.jumpToPage(index);
      },
      items: [
        bottomNavItem(icon: AppAssets.iconsHomeIcon, title: "Home", index: 0),
        bottomNavItem(
          title: "Booking",
          icon: AppAssets.iconsBookingIcon,
          index: 1,
        ),
        bottomNavItem(title: "Chat", icon: AppAssets.iconsChatIcon, index: 2),
        bottomNavItem(
          title: "Profile",
          icon: AppAssets.iconsProfileIcon,
          index: 3,
        ),
      ],
    );
  }

  BottomNavigationBarItem bottomNavItem({
    required String title,
    required String icon,
    required int index,
  }) {
    return BottomNavigationBarItem(
      icon: Container(
        padding: EdgeInsets.symmetric(horizontal: 8.w),
        child: Column(
          children: [
            SvgPicture.asset(
              icon,
              colorFilter: ColorFilter.mode(
                currentIndex == index
                    ? AppColours.primarycolor
                    : AppColours.naturalcolor,
                BlendMode.srcIn,
              ),
            ),
            Text(
              title,
              style: AppTextStyles.montserratSmallCaption.copyWith(
                color: currentIndex == index
                    ? AppColours.primarycolor
                    : AppColours.naturalcolor,
              ),
            ),
          ],
        ),
      ),
      label: title,
    );
  }
}

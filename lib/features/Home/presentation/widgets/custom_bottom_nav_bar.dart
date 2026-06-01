import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:stylish_bottom_bar/stylish_bottom_bar.dart';

class CustomBottomNavBar extends StatefulWidget {
  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });
  final int selectedIndex;
  final ValueChanged<int> onTap;
  @override
  State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  @override
  Widget build(BuildContext context) {
    return StylishBottomBar(
      currentIndex: widget.selectedIndex,
      option: AnimatedBarOptions(
        padding: const EdgeInsets.symmetric(vertical: 12),
      ),
      onTap: widget.onTap,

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

  BottomBarItem bottomNavItem({
    required String title,
    required String icon,
    required int index,
  }) {
    return BottomBarItem(
      icon: SvgPicture.asset(
        icon,
        colorFilter: ColorFilter.mode(
          widget.selectedIndex == index
              ? AppColours.primarycolor
              : AppColours.naturalcolor,
          BlendMode.srcIn,
        ),
      ),
      title: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Text(
          title,
          style: AppTextStyles.montserratSmallCaption.copyWith(
            color: widget.selectedIndex == index
                ? AppColours.primarycolor
                : AppColours.naturalcolor,
          ),
        ),
      ),
    );
  }
}

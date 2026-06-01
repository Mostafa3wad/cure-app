import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChatTabBar extends StatelessWidget {
  const ChatTabBar({super.key, required this.tabController});
  final TabController? tabController;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      child: TabBar(
        controller: tabController,
        dividerColor: Colors.transparent,
        tabAlignment: TabAlignment.start,
        labelPadding: EdgeInsets.symmetric(horizontal: 0.w),
        isScrollable: true,
        labelColor: Colors.white,
        unselectedLabelColor: AppColours.naturalcolor,
        unselectedLabelStyle: AppTextStyles.montserratButton,
        indicator: BoxDecoration(
          color: AppColours.primarycolor,
          borderRadius: BorderRadius.circular(8.r),
        ),
        padding: EdgeInsets.symmetric(vertical: 10.h),
        tabs: [
          _tapBarItem('All'),
          _tapBarItem('Unread'),
          _tapBarItem('Favorites'),
        ],
      ),
    );
  }

  Widget _tapBarItem(String title) {
    return Container(
      height: 34.h,
      alignment: Alignment.center,
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Text(title),
    );
  }
}

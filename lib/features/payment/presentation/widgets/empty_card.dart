import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EmptyCard extends StatelessWidget {
  const EmptyCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            "assets/images/credit-card.png",
            width: 200.w,
            height: 200.w,
          ),
          SizedBox(height: 16.h),
          Text(
            "Nothing to display here!",
            style: AppTextStyles.georgiaH3.copyWith(
              color: AppColours.blackColor,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8.h),
          Text(
            "Add your cards to make payment easier",
            style: AppTextStyles.georgiaButton.copyWith(
              color: AppColours.grey,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

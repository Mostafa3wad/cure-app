import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationsEmptyWidget extends StatelessWidget {
  const NotificationsEmptyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              AppAssets.notificationsNothing,
              width: 207.w,
              height: 207.h,
            ),
            const SizedBox(height: 20),
            Text('Nothing to display here!', style: AppTextStyles.montserratH3),
            Text(
              'We’ll notify you once we have new notifications.',
              textAlign: TextAlign.center,
              style: AppTextStyles.montserratButton.copyWith(
                color: AppColours.naturalcolor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

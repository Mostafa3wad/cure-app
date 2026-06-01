import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrivcyPolicyHeaderWidget extends StatelessWidget {
  const PrivcyPolicyHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text('Last Updated: ', style: AppTextStyles.georgiaSubheading),
            Text(
              '${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
              style: AppTextStyles.montserratButtonMedium.copyWith(
                color: AppColours.naturalcolor,
              ),
            ),
          ],
        ),
        SizedBox(height: 16.h),
        Text(
          'Welcome to Cure. Your privacy is important to us. This Privacy Policy explains how we collect, use, and protect your personal information when you use our doctor appointment booking app.',
          style: AppTextStyles.montserratButton.copyWith(
            color: AppColours.textsecondarycolor,
          ),
        ),
        SizedBox(height: 40.h),
      ],
    );
  }
}

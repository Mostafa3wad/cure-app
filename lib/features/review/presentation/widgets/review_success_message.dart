import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/core/widgets/app_custom_button.dart';
import 'package:cure_app/features/center_home/presentation/pages/center_home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gif/gif.dart';

class ReviewSuceessMessage extends StatelessWidget {
  const ReviewSuceessMessage({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(48),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Gif(
            image: const AssetImage(AppAssets.iconsSuccessGifIcon),
            autostart: Autostart.loop,
            onFetchCompleted: () {},
          ),
          const SizedBox(height: 24),
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                "Thanks for your review",
                style: AppTextStyles.georgiaH3.copyWith(
                  color: AppColours.textcolor,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          AppCustomButton(
            onPressed: () {
              Navigator.of(context).pop();

              Navigator.of(context).pop();
            },
            text: "Done",
            borderColor: AppColours.textcolor,
            backgroundColor: AppColours.textcolor,
            borderRadius: BorderRadius.circular(50),
            textStyle: AppTextStyles.georgiaH2.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
            size: Size(MediaQuery.sizeOf(context).width, 48.h),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(
                  builder: (context) {
                    return const CenterHomePage();
                  },
                ),
              );
            },
            child: Text(
              "Back to Home",
              style: AppTextStyles.georgiaH3.copyWith(
                color: const Color(0xff6B7280),
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

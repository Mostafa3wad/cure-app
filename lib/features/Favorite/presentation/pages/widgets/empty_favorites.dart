import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class EmptyFavorites extends StatelessWidget {
  const EmptyFavorites({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(AppAssets.iconsEmptyFavorites),
          Text(
            "Your favorite!",
            style: AppTextStyles.georgiaH3.copyWith(color: Colors.black),
          ),
          const SizedBox(height: 10),
          Text(
            "Add your favorite to find it easily",
            style: AppTextStyles.montserratButton.copyWith(
              color: AppColours.naturalcolor,
            ),
          ),
        ],
      ),
    );
  }
}

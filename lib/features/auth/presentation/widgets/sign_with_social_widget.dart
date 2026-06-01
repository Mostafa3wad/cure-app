import 'dart:io';
import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/core/utils/app_strings.dart';
import 'package:cure_app/core/widgets/app_custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class SocialOption {
  final String text;
  final String icon;
  final bool visible;
  final VoidCallback? onPressed;

  const SocialOption({
    required this.text,
    required this.icon,
    required this.visible,
    this.onPressed,
  });
}

class SignInWithSocialWidget extends StatelessWidget {
  const SignInWithSocialWidget({
    super.key,
    this.onFacebookTab,
    this.onGoogleTab,
    this.onAppleTab,
    required this.isLogin,
  });
  final bool isLogin;
  final VoidCallback? onFacebookTab;
  final VoidCallback? onGoogleTab;
  final VoidCallback? onAppleTab;

  bool _isAppleAvailable() {
    if (kIsWeb) return false;
    return Platform.isIOS;
  }

  @override
  Widget build(BuildContext context) {
    final List<SocialOption> signInOptions = [
      SocialOption(
        text: isLogin
            ? AppStrings.signInfacebookbutton
            : AppStrings.signUpfacebookbutton,
        icon: AppAssets.facebookIcon,
        visible: false,
        onPressed: onFacebookTab,
      ),
      SocialOption(
        text: isLogin
            ? AppStrings.signIngooglebutton
            : AppStrings.signUpgooglebutton,
        icon: AppAssets.googleIcon,
        visible: true,
        onPressed: onGoogleTab,
      ),
      SocialOption(
        text: isLogin
            ? AppStrings.signInapplebutton
            : AppStrings.signUpapplebutton,
        icon: AppAssets.appleIcon,
        visible: _isAppleAvailable(),
        onPressed: onAppleTab,
      ),
    ];

    final visibleOptions = signInOptions.where((item) => item.visible).toList();

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final option = visibleOptions[index];
        return AppCustomButton(
          text: option.text,
          icon: SvgPicture.asset(option.icon, width: 24.w, height: 24.h),
          textStyle: AppTextStyles.montserratButtonMedium.copyWith(
            color: AppColours.textsecondarycolor,
          ),
          backgroundColor: AppColours.backgroundcolor,
          borderColor: AppColours.bordercolor,
          size: Size(396.w, 48.h),
          onPressed: option.onPressed,
        );
      },
      separatorBuilder: (context, index) => SizedBox(height: 16.h),
      itemCount: visibleOptions.length,
    );
  }
}

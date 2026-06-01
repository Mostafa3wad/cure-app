import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/core/extenstions/extenstions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        MediaQuery.of(context).viewInsets.bottom == 0
            ? context.pop()
            : FocusScope.of(context).unfocus();
      },
      icon: SvgPicture.asset(AppAssets.backIcon, width: 24.w, height: 24.h),
    );
  }
}

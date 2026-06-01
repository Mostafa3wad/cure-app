import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/core/utils/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class SettingsOptions {
  String title;
  String iconPath;
  VoidCallback? onTap;
  SettingsOptions({required this.title, required this.iconPath, this.onTap});
}

class SettingsOptionsListWidget extends StatelessWidget {
  const SettingsOptionsListWidget({
    super.key,
    this.onPasswordManTap,
    this.onDeleteAccTap,
  });
  final VoidCallback? onPasswordManTap;
  final VoidCallback? onDeleteAccTap;

  List<SettingsOptions> get options => [
    SettingsOptions(
      title: AppStrings.passwordManagement,
      iconPath: AppAssets.keyIcon,
      onTap: onPasswordManTap,
    ),
    SettingsOptions(
      title: AppStrings.deleteAcc,
      iconPath: AppAssets.iconsUser,
      onTap: onDeleteAccTap,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: options[index].onTap,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              height: 48.h,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColours.backgroundsecondarycolor,
                borderRadius: BorderRadius.all(Radius.circular(6.r)),
                border: Border.all(color: AppColours.backgroundsecondarycolor),
              ),
              child: Row(
                children: [
                  SvgPicture.asset(
                    options[index].iconPath,
                    height: 24.h,
                    width: 24.w,
                    colorFilter: const ColorFilter.mode(
                      AppColours.textcolor,
                      BlendMode.srcIn,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    options[index].title,
                    style: AppTextStyles.montserratButton,
                  ),
                  const Spacer(),
                  Visibility(
                    visible: index == 0,
                    child: Icon(
                      Icons.arrow_forward_ios,
                      size: 16.w,
                      color: AppColours.naturalcolor,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
        separatorBuilder: (context, index) => SizedBox(height: 16.h),
        itemCount: 2,
      ),
    );
  }
}

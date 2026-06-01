import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/utils/app_strings.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/features/profile/presetation/cubit/profile_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_switch/flutter_switch.dart';

class ProfileOptionsListWidget extends StatefulWidget {
  const ProfileOptionsListWidget({
    super.key,
    this.onNotificationTap,
    this.onPaymentMethodTap,
    this.onFavoriteTap,
    this.onSettingsTap,
    this.onFaqTap,
    this.onPrivacyTap,
    this.onLogoutTap,
  });
  final Function()? onNotificationTap;
  final Function()? onPaymentMethodTap;
  final Function()? onFavoriteTap;
  final Function()? onSettingsTap;
  final Function()? onFaqTap;
  final Function()? onPrivacyTap;
  final Function()? onLogoutTap;

  @override
  State<ProfileOptionsListWidget> createState() =>
      _ProfileOptionsListWidgetState();
}

class ProfileOptionsList {
  final String title;
  final String iconPath;
  final Function()? onTap;
  final bool visable;

  ProfileOptionsList({
    required this.title,
    required this.iconPath,
    this.onTap,
    this.visable = true,
  });
}

class _ProfileOptionsListWidgetState extends State<ProfileOptionsListWidget> {
  List<ProfileOptionsList> get profilelist => [
    ProfileOptionsList(
      title: AppStrings.notifications,
      iconPath: AppAssets.iconsBell,
      onTap: widget.onNotificationTap,
    ),
    ProfileOptionsList(
      title: AppStrings.paymentMethod,
      iconPath: AppAssets.iconPaymentMethod,
      onTap: widget.onPaymentMethodTap,
    ),
    ProfileOptionsList(
      title: AppStrings.favorite,
      iconPath: AppAssets.iconsFavoriteIcon,
      onTap: widget.onFavoriteTap,
    ),
    ProfileOptionsList(
      title: AppStrings.settings,
      iconPath: AppAssets.iconsSettings,
      onTap: widget.onSettingsTap,
      visable: false,
    ),
    ProfileOptionsList(
      title: AppStrings.faqs,
      iconPath: AppAssets.iconsChat,
      onTap: widget.onFaqTap,
    ),
    ProfileOptionsList(
      title: AppStrings.privacyPolicy,
      iconPath: AppAssets.iconsLock,
      onTap: widget.onPrivacyTap,
    ),
    ProfileOptionsList(
      title: AppStrings.logout,
      iconPath: AppAssets.iconsLogout,
      onTap: widget.onLogoutTap,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProfileCubit>();
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: profilelist.length,
      separatorBuilder: (context, index) {
        final item = profilelist[index];
        if (item.visable) {
          return SizedBox(height: 24.h);
        }
        return const SizedBox.shrink();
      },
      itemBuilder: (context, index) {
        final item = profilelist[index];
        if (item.visable) {
          return InkWell(
            borderRadius: BorderRadius.circular(8.r),
            onTap: index == 0 ? null : item.onTap,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              height: 48.h,
              decoration: BoxDecoration(
                color: AppColours.backgroundsecondarycolor,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                children: [
                  Image.asset(item.iconPath, width: 24.w, height: 24.h),
                  SizedBox(width: 8.w),
                  Text(
                    item.title,
                    style: AppTextStyles.montserratButton.copyWith(
                      color: index == 6
                          ? AppColours.errorcolor
                          : AppColours.secondarycolor,
                    ),
                  ),
                  const Spacer(),
                  if (index == 0)
                    BlocBuilder<ProfileCubit, ProfileState>(
                      builder: (context, state) {
                        bool isLoading = false;
                        final isNotification = cubit.receiveNotifications;
                        if (state is GetNotificationsSettingsState) {
                          isLoading = state.isLoading;
                        }
                        if (state is ToggleNotificationsState) {
                          isLoading = state.isLoading;
                        }
                        return isLoading
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: AppColours.primarycolor,
                                ),
                              )
                            : FlutterSwitch(
                                width: 50,
                                height: 28,
                                toggleSize: 20,
                                value: isNotification ?? false,
                                borderRadius: 35.0,
                                padding: 4.0,
                                activeColor: AppColours.successcolor,
                                inactiveColor: AppColours.bordercolor,
                                activeToggleColor: AppColours.backgroundcolor,
                                inactiveToggleColor: AppColours.backgroundcolor,
                                onToggle: (val) {
                                  cubit.toggleNotifications();
                                },
                              );
                      },
                    )
                  else if (index != 6)
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 16.w,
                      color: AppColours.naturalcolor,
                    ),
                ],
              ),
            ),
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}

import 'package:cure_app/core/di/injection_container.dart';
import 'package:cure_app/core/helpers/app_local_storage_helper.dart';
import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/features/Home/presentation/widgets/location_drop_down.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UserDataAppBar extends StatefulWidget {
  const UserDataAppBar({super.key});

  @override
  State<UserDataAppBar> createState() => _UserDataAppBarState();
}

class _UserDataAppBarState extends State<UserDataAppBar> {
  String? _userName;
  String? _address;

  @override
  void initState() {
    super.initState();
    _loadUserName();
    _loadAddress();
  }

  Future<void> _loadUserName() async {
    final user = sl<LocalStorageService>().getCachedUser();
    if (!mounted) return;
    setState(() {
      _userName = user?.name ?? '';
    });
  }

  Future<void> _loadAddress() async {
    final user = sl<LocalStorageService>().getCachedUser();
    if (!mounted) return;
    setState(() {
      _address = user?.address ?? '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _userName?.isNotEmpty == true
              ? 'Welcome back, $_userName'
              : 'Welcome back,',
          style: AppTextStyles.georgiaCaption.copyWith(
            color: AppColours.textcolor,
          ),
        ),
        SizedBox(height: 4.h),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              AppAssets.iconsAppBarLocationIcon,
              width: 18.w,
              height: 18.h,
            ),
            Flexible(
              child: FittedBox(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _address?.isNotEmpty == true
                          ? _address!
                          : ' No Location Added',
                      style: AppTextStyles.montserratSmallCaption.copyWith(
                        color: AppColours.naturalcolor.shade700,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    InkWell(
                      // style: IconButton.styleFrom(
                      //   padding: EdgeInsets.zero,
                      //   fixedSize: Size(16.w, 16.h),
                      // ),
                      splashColor: Colors.grey.shade300,
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return const Align(
                              alignment: Alignment.topCenter,
                              child: Padding(
                                padding: EdgeInsets.only(top: 80),
                                child: LocationDropDown(),
                              ),
                            );
                          },
                        );
                      },

                      child: const Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: AppColours.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

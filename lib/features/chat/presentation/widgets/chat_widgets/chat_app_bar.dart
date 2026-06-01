// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:cure_app/core/network/api_endpoints.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/theme/app_colours.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/constants/app_assets.dart';

class ChatAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ChatAppBar({
    super.key,
    required this.doctorName,
    required this.doctorImg,
  });

  final String doctorName;
  final String doctorImg;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back_ios),
          ),
        ],
      ),
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 20.r,
            backgroundColor: AppColours.naturalcolor[100],
            backgroundImage: const AssetImage('assets/icons/person.png'),
            child: doctorImg.isNotEmpty
                ? ClipOval(
                    child: Image.network(
                      '${ApiEndpoints.baseUrl}$doctorImg',
                      fit: BoxFit.cover,
                      height: 50.h,
                      width: 50.w,
                    ),
                  )
                : Container(),
          ),
          SizedBox(width: 8.w),
          SizedBox(
            width: 147.w,
            child: Text(
              'Dr $doctorName',
              style: AppTextStyles.montserratButton,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
      centerTitle: false,
      actions: [
        IconButton(
          onPressed: () {},
          icon: SvgPicture.asset(AppAssets.videoCamera),
        ),
        IconButton(onPressed: () {}, icon: SvgPicture.asset(AppAssets.call)),
        IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(80.h);
}

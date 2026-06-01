import 'package:cached_network_image/cached_network_image.dart';
import 'package:cure_app/core/di/injection_container.dart';
import 'package:cure_app/core/extenstions/extenstions.dart';
import 'package:cure_app/core/helpers/app_local_storage_helper.dart';
import 'package:cure_app/core/network/api_endpoints.dart';
import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/features/Favorite/presentation/pages/favorite_page.dart';
import 'package:cure_app/features/Home/presentation/widgets/home_app_bar_icon.dart';
import 'package:cure_app/features/Home/presentation/widgets/user_data_app_bar.dart';
import 'package:cure_app/features/notifications/presentation/pages/notifications_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeAppBar extends StatefulWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  State<HomeAppBar> createState() => _HomeAppBarState();

  @override
  Size get preferredSize => Size.fromHeight(80.h);
}

class _HomeAppBarState extends State<HomeAppBar> {
  String _image = '';

  @override
  void initState() {
    super.initState();
    _loadUserImage();
  }

  Future<void> _loadUserImage() async {
    final user = sl<LocalStorageService>().getCachedUser();
    if (!mounted) return;
    setState(() {
      _image = user?.imgUrl ?? '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: AppBar(
        automaticallyImplyLeading: false,
        surfaceTintColor: Colors.white,
        backgroundColor: Colors.white,
        title: Row(
          children: [
            CircleAvatar(
              radius: 21,
              backgroundColor: AppColours.naturalcolor[100],
              backgroundImage: const AssetImage('assets/icons/person.png'),
              child: ClipOval(
                child: CachedNetworkImage(
                  errorWidget: (context, url, error) {
                    return const SizedBox();
                  },
                  imageUrl: '${ApiEndpoints.baseUrl}$_image',
                  fit: BoxFit.cover,
                  height: 50.h,
                  width: 50.w,
                ),
              ),
            ),

            SizedBox(width: 8.w),
            const Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: UserDataAppBar(),
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                HomeAppBarIcon(
                  externalIcon: AppAssets.iconsFavoriteIcon,
                  onPressed: () {
                    context.pushTo(const FavoritePage());
                  },
                ),
                SizedBox(width: 10.w),
                HomeAppBarIcon(
                  externalIcon: AppAssets.iconsBell,
                  onPressed: () {
                    context.pushTo(const NotificationsPage());
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

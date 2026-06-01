import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class FavoriteTabs extends StatefulWidget {
  const FavoriteTabs({super.key, required this.tabController});

  final TabController tabController;

  @override
  State<FavoriteTabs> createState() => _FavoriteTabsState();
}

class _FavoriteTabsState extends State<FavoriteTabs> {
  @override
  Widget build(BuildContext context) {
    return TabBar(
      indicatorSize: TabBarIndicatorSize.tab,
      controller: widget.tabController,
      onTap: (value) {
        setState(() {});
      },
      indicatorColor: AppColours.primarycolor,
      tabs: [
        Tab(
          child: Text(
            "Doctors",
            style: AppTextStyles.georgiaButton.copyWith(
              color: widget.tabController.index == 0
                  ? AppColours.primarycolor
                  : AppColours.textcolor,
            ),
          ),
        ),
        Tab(
          child: Text(
            "Hospital",
            style: AppTextStyles.georgiaButton.copyWith(
              color: widget.tabController.index == 1
                  ? AppColours.primarycolor
                  : AppColours.textcolor,
            ),
          ),
        ),
      ],
    );
  }
}

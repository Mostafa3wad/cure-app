// import 'package:cure_app/features/Doctors/domain/entities/doctor_enitiy.dart';
// import 'package:cure_app/features/Favorite/presentation/pages/widgets/favorite_tabs.dart';
// import 'package:cure_app/features/Favorite/presentation/pages/widgets/favorite_tabs_body.dart';
// import 'package:flutter/material.dart';

// class NotEmptyFavorites extends StatefulWidget {
//   const NotEmptyFavorites({super.key, required this.doctors});
//   final List<DoctorEntity> doctors;
//   @override
//   State<NotEmptyFavorites> createState() => _NotEmptyFavoritesState();
// }

// class _NotEmptyFavoritesState extends State<NotEmptyFavorites>
//     with SingleTickerProviderStateMixin {
//   late TabController tabController;
//   @override
//   void initState() {
//     super.initState();
//     tabController = TabController(length: 2, vsync: this);
//   }

//   @override
//   void dispose() {
//     tabController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(16.0),
//       child: Column(
//         children: [
//           FavoriteTabs(tabController: tabController),
//           Expanded(child: FavoriteTabsBody(tabController: tabController)),
//         ],
//       ),
//     );
//   }
// }

import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/widgets/doctor_card.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_enitiy.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotEmptyFavorites extends StatefulWidget {
  const NotEmptyFavorites({super.key, required this.doctors});
  final List<DoctorEntity> doctors;
  @override
  State<NotEmptyFavorites> createState() => _NotEmptyFavoritesState();
}

class _NotEmptyFavoritesState extends State<NotEmptyFavorites> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Text(
            "Doctors",
            style: AppTextStyles.georgiaButton.copyWith(
              color: AppColours.textcolor,
            ),
          ),
          Expanded(
            child: ListView.separated(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.only(
                top: 16,
                bottom: MediaQuery.of(context).padding.bottom == 0
                    ? 24.h
                    : MediaQuery.of(context).padding.bottom,
              ),
              separatorBuilder: (context, index) {
                return SizedBox(height: 16.h);
              },
              itemCount: widget.doctors.length,
              itemBuilder: (context, index) {
                return DoctorCard(
                  doctor: widget.doctors[index],
                  isFavorite: widget.doctors[index].isFavourite!,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

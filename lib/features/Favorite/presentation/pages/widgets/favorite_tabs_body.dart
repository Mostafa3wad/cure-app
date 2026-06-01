// import 'package:cure_app/features/Doctors/domain/entities/doctor_enitiy.dart';
// import 'package:cure_app/features/Favorite/presentation/pages/widgets/hospital_card.dart';
// import 'package:cure_app/core/widgets/doctor_card.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// class FavoriteTabsBody extends StatelessWidget {
//   const FavoriteTabsBody({super.key,  required this.doctors});

//   final List<DoctorEntity> doctors;

//   @override
//   Widget build(BuildContext context) {
//     return TabBarView(
//       physics: const NeverScrollableScrollPhysics(),
//       controller: tabController,
//       children: [
//         ListView.separated(
//           physics: const BouncingScrollPhysics(),
//           padding: EdgeInsets.only(
//             top: 16,
//             bottom: MediaQuery.of(context).padding.bottom == 0
//                 ? 24.h
//                 : MediaQuery.of(context).padding.bottom,
//           ),
//           separatorBuilder: (context, index) {
//             return SizedBox(height: 16.h);
//           },
//           itemCount: 5,
//           itemBuilder: (context, index) {
//             return const DoctorCard(isFavorite: true);
//           },
//         ),

//         ListView.separated(
//           physics: const BouncingScrollPhysics(),
//           padding: EdgeInsets.only(
//             top: 16,
//             bottom: MediaQuery.of(context).padding.bottom == 0
//                 ? 24.h
//                 : MediaQuery.of(context).padding.bottom,
//           ),
//           separatorBuilder: (context, index) {
//             return SizedBox(height: 16.h);
//           },
//           itemCount: 10,
//           itemBuilder: (context, index) {
//             return const HospitalCard(isFavorite: true);
//           },
//         ),
//       ],
//     );
//   }
// }

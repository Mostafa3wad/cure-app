// import 'package:cure_app/core/theme/app_colours.dart';
// import 'package:cure_app/core/theme/app_text_styles.dart';
// import 'package:cure_app/core/utils/app_assets.dart';
// import 'package:cure_app/core/widgets/is_favorite.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';

// class HospitalCard extends StatelessWidget {
//   const HospitalCard({super.key, this.isFavorite});
//   final bool? isFavorite;
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(15),
//         border: Border.all(color: AppColours.bordercolor),
//       ),
//       child: IntrinsicHeight(
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             Container(
//               width: 89.w,
//               decoration: const BoxDecoration(
//                 borderRadius: BorderRadius.only(
//                   topLeft: Radius.circular(15),
//                   bottomLeft: Radius.circular(15),
//                 ),
//                 image: DecorationImage(
//                   fit: BoxFit.cover,
//                   image: AssetImage(Assets.imagesHospitalImageTest),
//                 ),
//               ),
//             ),
//             SizedBox(width: 10.w),
//             Flexible(
//               child: FittedBox(
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(vertical: 8),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Text(
//                             "El-maadi Clinic",
//                             style: AppTextStyles.georgiaButton.copyWith(
//                               color: Colors.black,
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           Row(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               Image.asset(
//                                 Assets.iconsAppBarLocationIcon,
//                                 width: 18.w,
//                                 height: 18.h,
//                               ),
//                               Text(
//                                 "129,El-Nasr Street, Cairo",
//                                 maxLines: 1,
//                                 style: AppTextStyles.montserratSmallCaption
//                                     .copyWith(
//                                       color: AppColours.naturalcolor.shade700,
//                                     ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 8),
//                       Row(
//                         children: [
//                           Icon(
//                             Icons.star_rate_rounded,
//                             color: const Color(0xffF9E000),
//                             size: 25.r,
//                           ),
//                           const SizedBox(width: 6),
//                           Text(
//                             "4.8",
//                             style: AppTextStyles.montserratCaptionMedium
//                                 .copyWith(color: AppColours.textcolor),
//                           ),
//                           const SizedBox(width: 18),
//                           SvgPicture.asset(Assets.iconsClockIcon),
//                           const SizedBox(width: 10),
//                           Text(
//                             "9:30am - 8:00pm",
//                             style: AppTextStyles.montserratCaptionMedium
//                                 .copyWith(color: AppColours.textcolor),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//             IsFavorite(isFavorite: isFavorite),
//           ],
//         ),
//       ),
//     );
//   }
// }

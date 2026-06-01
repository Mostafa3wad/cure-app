// import 'package:cure_app/core/theme/app_text_styles.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:lottie/lottie.dart';

// class LottieError extends StatelessWidget {
//   const LottieError({
//     super.key,
//     required this.title,
//     this.message,
//     this.onRetry,
//     required this.lottieImage,
//   });

//   final String title;
//   final String? message;
//   final VoidCallback? onRetry;
//   final String lottieImage;

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: SingleChildScrollView(
//         padding: EdgeInsets.symmetric(horizontal: 24.w),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             // 🎞 Animated error illustration (optional)
//             Lottie.asset(
//               lottieImage, // حط هنا لوتي error
//               width: 180.w,
//               height: 150.h,
//               repeat: true,
//             ),
//             // 🩶 Title
//             Text(
//               title,
//               textAlign: TextAlign.center,
//               style: AppTextStyles.montserratButtonMedium.copyWith(
//                 color: const Color.fromARGB(255, 170, 16, 16),
//               ),
//             ),

//             // 💬 Message
//             if (message != null) ...[
//               SizedBox(height: 10.h),
//               Text(
//                 message!,
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   fontSize: 15.sp,
//                   color: Colors.grey.shade600,
//                   height: 1.4,
//                 ),
//               ),
//             ],

//             SizedBox(height: 24.h),

//             // 🔁 Retry Button
//             if (onRetry != null)
//               ElevatedButton.icon(
//                 onPressed: onRetry,
//                 icon: const Icon(Icons.refresh_rounded, color: Colors.white),
//                 label: const Text(
//                   "Try Again",
//                   style: TextStyle(color: Colors.white),
//                 ),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color.fromARGB(255, 75, 8, 8),
//                   elevation: 3,
//                   padding: EdgeInsets.symmetric(
//                     horizontal: 30.w,
//                     vertical: 14.h,
//                   ),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(14),
//                   ),
//                 ),
//               ),

//             SizedBox(height: 10.h),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class LottieErrorLarge extends StatelessWidget {
  const LottieErrorLarge({
    super.key,
    required this.title,
    this.message,
    this.onRetry,
    required this.lottieImage,
  });

  final String title;
  final String? message;
  final VoidCallback? onRetry;
  final String lottieImage;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(
              lottieImage,
              width: 100.w,
              height: 100.h,
              repeat: true,
            ),
            SizedBox(height: 12.h),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextStyles.montserratButtonMedium.copyWith(
                fontSize: 20.sp,
                color: const Color(0xFFAA1010),
              ),
            ),
            if (message != null) ...[
              SizedBox(height: 10.h),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15.sp,
                  color: Colors.grey.shade600,
                  height: 1.4,
                ),
              ),
            ],
            if (onRetry != null) ...[
              SizedBox(height: 28.h),
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh_rounded, color: Colors.white),
                label: const Text(
                  "Try Again",
                  style: TextStyle(color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4B0808),
                  elevation: 3,
                  padding: EdgeInsets.symmetric(
                    horizontal: 32.w,
                    vertical: 14.h,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class LottieErrorMini extends StatelessWidget {
  const LottieErrorMini({
    super.key,
    required this.title,
    this.message,
    this.onRetry,
    required this.lottieImage,
  });

  final String title;
  final String? message;
  final VoidCallback? onRetry;
  final String lottieImage;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(lottieImage, width: 120.w, height: 100.h),
          SizedBox(height: 8.h),
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTextStyles.montserratButtonMedium.copyWith(
              fontSize: 16.sp,
              color: const Color(0xFFAA1010),
            ),
          ),
          if (message != null) ...[
            SizedBox(height: 6.h),
            Text(
              message!,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13.sp, color: Colors.grey.shade600),
            ),
          ],
          if (onRetry != null) ...[
            SizedBox(height: 12.h),
            TextButton.icon(
              onPressed: onRetry,
              icon: const Icon(
                Icons.refresh_rounded,
                size: 18,
                color: Color(0xFF4B0808),
              ),
              label: const Text(
                "Retry",
                style: TextStyle(color: Color(0xFF4B0808)),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class NoDataFoundLottie extends StatelessWidget {
  const NoDataFoundLottie({super.key, this.onRetry, this.title, this.message});

  final VoidCallback? onRetry;
  final String? title, message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 40.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Lottie.asset(AppAssets.notFound, width: 200.w, height: 180.h),
            SizedBox(height: 12.h),
            Text(
              title ?? "No Data Found",
              style: AppTextStyles.montserratButtonMedium.copyWith(
                fontSize: 18.sp,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              message ??
                  "We couldn’t find any data to display right now.\nTry refreshing or come back later.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14.sp, color: Colors.grey.shade600),
            ),
            if (onRetry != null) ...[
              SizedBox(height: 22.h),
              ElevatedButton(
                onPressed: onRetry,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueGrey,
                  padding: EdgeInsets.symmetric(
                    horizontal: 28.w,
                    vertical: 12.h,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  "Refresh",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}


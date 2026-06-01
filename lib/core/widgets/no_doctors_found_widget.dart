import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/widgets/try_again_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NoDoctorsFoundWidget extends StatelessWidget {
  const NoDoctorsFoundWidget({super.key, this.onPressed});
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.medical_information_outlined,
              size: 90,
              color: AppColours.naturalcolor.withAlpha((255 * 0.7).round()),
            ),
            const SizedBox(height: 16),
            Text(
              "No doctors found",
              style: TextStyle(
                fontSize: 18.sp,
                color: AppColours.naturalcolor,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "We couldn’t find any doctors in this specialty.\nTry choosing another one or come back later.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14.sp, color: Colors.grey),
            ),
            const SizedBox(height: 24),
            if (onPressed != null) TryAgainButton(onPressed: onPressed),
          ],
        ),
      ),
    );
  }
}

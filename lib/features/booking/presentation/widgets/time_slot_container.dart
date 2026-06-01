import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TimeSlotContainer extends StatelessWidget {
  const TimeSlotContainer({
    super.key,
    required this.isSelected,
    required this.time,
  });
  final bool isSelected;
  final String time;
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: 40.h,
      width: 105.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: isSelected
            ? AppColours.primarycolor
            : AppColours.backgroundsecondarycolor,
      ),
      child: Center(
        child: Text(
          time,
          style: AppTextStyles.montserratCaptionMedium.copyWith(
            color: isSelected ? Colors.white : AppColours.naturalcolor.shade700,
          ),
        ),
      ),
    );
  }
}

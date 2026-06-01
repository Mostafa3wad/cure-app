// ignore_for_file: deprecated_member_use

import 'package:cure_app/core/theme/app_colours.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';

class PaymentOptionTile extends StatelessWidget {
  final String title;
  final String selectedPaymentMethod;
  final Widget icon;
  final ValueChanged<String> onSelect;

  const PaymentOptionTile({
    super.key,
    required this.title,
    required this.selectedPaymentMethod,
    required this.icon,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    bool isSelected = selectedPaymentMethod == title;

    return GestureDetector(
      onTap: () => onSelect(title),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.green.withValues(alpha: 0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Radio<String>(
                  value: title,
                  groupValue: selectedPaymentMethod,
                  activeColor: Colors.green,
                  onChanged: (val) => onSelect(val!),
                ),
                Text(
                  title,
                  style: AppTextStyles.montserratButton.copyWith(
                    color: AppColours.blackColor,
                  ),
                ),
              ],
            ),
            icon,
          ],
        ),
      ),
    );
  }
}

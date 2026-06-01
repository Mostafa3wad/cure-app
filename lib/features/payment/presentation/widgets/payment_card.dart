// ignore_for_file: deprecated_member_use

import 'package:cure_app/core/utils/app_dialogs.dart';
import 'package:cure_app/features/payment/domain/entities/card_entity.dart';
import 'package:cure_app/features/payment/presentation/cubit/payment_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colours.dart';
import '../../../../core/theme/app_text_styles.dart';

class PaymentCard extends StatelessWidget {
  final String maskedNumber;
  final bool isSelected;
  final ValueChanged<bool> onSelect;
  final CardEntity card;

  const PaymentCard({
    super.key,
    required this.card,
    required this.maskedNumber,
    required this.isSelected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: () {
        AppDialogs.showConfirmationDialog(
          context,
          title: 'Delete Card',
          message: 'are you sure you want to delete this card?',
          confirmText: 'Delete',
          confirmColor: AppColours.errorcolor,
          onConfirm: () {
            context.read<PaymentCubit>().deleteCard(card.id);
            Navigator.pop(context);
          },
        );
      },
      child: Container(
        height: 50.h,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
        margin: EdgeInsets.symmetric(vertical: 8.h),
        decoration: BoxDecoration(
          color: AppColours.naturalcolor[50],
          borderRadius: BorderRadius.circular(6.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Image.asset("assets/images/visa.png"),
                SizedBox(width: 8.w),
                Text(
                  '${card.brand} $maskedNumber',
                  style: AppTextStyles.montserratButton.copyWith(
                    color: Colors.black,
                  ),
                ),
              ],
            ),

            Radio<bool>(
              value: true,
              groupValue: isSelected,
              onChanged: (value) {
                onSelect(value!);
              },
              activeColor: Colors.green,
            ),
          ],
        ),
      ),
    );
  }
}

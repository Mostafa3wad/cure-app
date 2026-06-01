import 'package:cure_app/core/theme/app_colours.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'payment_option_tile.dart';

class PaymentMethodSection extends StatelessWidget {
  final String selectedPaymentMethod;
  final ValueChanged<String> onSelectMethod;

  const PaymentMethodSection({
    super.key,
    required this.selectedPaymentMethod,
    required this.onSelectMethod,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Payment Method",
          style: AppTextStyles.georgiaSubheading.copyWith(
            color: AppColours.blackColor,
          ),
        ),
        SizedBox(height: 16.h),

        PaymentOptionTile(
          title: "Credit Card",
          selectedPaymentMethod: selectedPaymentMethod,
          icon: Image.asset('assets/images/visa.png', height: 24.h),
          onSelect: onSelectMethod,
        ),
        SizedBox(height: 12.h),

        PaymentOptionTile(
          title: "PayPal",
          selectedPaymentMethod: selectedPaymentMethod,
          icon: Image.asset('assets/images/paypal.png', height: 24.h),
          onSelect: onSelectMethod,
        ),
        SizedBox(height: 12.h),

        PaymentOptionTile(
          title: "Cash",
          selectedPaymentMethod: selectedPaymentMethod,
          icon: Icon(Icons.money, size: 24.h),
          onSelect: onSelectMethod,
        ),
        SizedBox(height: 20.h),

       // const AddNewCardButton(),
      ],
    );
  }
}

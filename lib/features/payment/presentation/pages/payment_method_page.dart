// ignore_for_file: deprecated_member_use

import 'package:cure_app/core/constants/route_names.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colours.dart';

class PaymentMethodPage extends StatefulWidget {
  const PaymentMethodPage({super.key});

  @override
  State<PaymentMethodPage> createState() => _PaymentMethodPageState();
}

class _PaymentMethodPageState extends State<PaymentMethodPage> {
  String _selectedPaymentMethod = 'mastercard';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Payment Method', style: AppTextStyles.georgiaH3),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20.h),
            Text('Credit / Debit Card', style: AppTextStyles.georgiaSubheading),
            SizedBox(height: 20.h),
            _buildPaymentMethods(
              icon: 'assets/images/mastercard.png',
              title: 'Mastercard',
              isIcon: true,
              groupValue: _selectedPaymentMethod,
              onTap: () => Navigator.pushNamed(context, RouteNames.visaVersio),
            ),
            _buildPaymentMethods(
              icon: 'assets/images/visa.png',
              title: 'Visa',
              isIcon: true,
              groupValue: _selectedPaymentMethod,
              onTap: () => Navigator.pushNamed(context, RouteNames.visaVersio),
            ),
            SizedBox(height: 20.h),
            Text('Mobile Wallets', style: AppTextStyles.georgiaSubheading),
            SizedBox(height: 20.h),
            _buildPaymentMethods(
              icon: 'assets/images/paypal.png',
              title: 'Paypal',
              isIcon: false,
              groupValue: _selectedPaymentMethod,
              value: 'paypal',
              onChanged: (value) {
                setState(() {
                  _selectedPaymentMethod = value.toString();
                });
              },
            ),
            _buildPaymentMethods(
              icon: 'assets/images/applepay.png',
              title: 'Apple Pay',
              isIcon: false,
              groupValue: _selectedPaymentMethod,
              value: 'apple_pay',
              onChanged: (value) {
                setState(() {
                  _selectedPaymentMethod = value.toString();
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentMethods<T>({
    required String icon,
    required String title,
    bool isIcon = true,
    VoidCallback? onTap,
    T? groupValue,
    T? value,
    ValueChanged<T?>? onChanged,
  }) {
    return GestureDetector(
      onTap: onTap,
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
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  height: 30.h,
                  width: 30.w,
                  alignment: Alignment.center,
                  padding: const EdgeInsets.only(left: 10),
                  child: Image.asset(icon, height: 30.h),
                ),
                SizedBox(width: 8.w),
                Text(title, style: AppTextStyles.montserratButton),
              ],
            ),
            if (isIcon)
              IconButton(
                onPressed: onTap,
                icon: const Icon(
                  Icons.arrow_forward_ios,
                  color: AppColours.grey,
                ),
              )
            else
              Radio<T>(
                value: value as T,
                groupValue: groupValue,
                onChanged: onChanged,
                activeColor: AppColours.successcolor,
              ),
          ],
        ),
      ),
    );
  }
}

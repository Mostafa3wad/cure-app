import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/core/widgets/app_custom_button.dart';
import 'package:cure_app/features/booking/presentation/view%20model/Booking%20Cubit/booking_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CancelWarningMessage extends StatelessWidget {
  const CancelWarningMessage({
    super.key,
    required this.parentContext,
    required this.bookingID,
  });
  final BuildContext parentContext;
  final int bookingID;
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(48)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(AppAssets.warningIcon),
          const SizedBox(height: 24),

          Text(
            "Warning!",
            style: AppTextStyles.georgiaH3.copyWith(
              color: const Color(0xffFFA726),
            ),
          ),

          const SizedBox(height: 24),

          Text(
            "Cancellation must be made at least 24 hours in advance to receive a refund",
            style: AppTextStyles.montserratCaption.copyWith(
              color: const Color(0xff6B7280),
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 30),

          Text(
            "Are you sure?",
            style: AppTextStyles.montserratCaption.copyWith(
              color: const Color(0xff6B7280),
              fontWeight: FontWeight.w400,
            ),
          ),

          const SizedBox(height: 16),

          AppCustomButton(
            onPressed: () {
              Navigator.of(context).pop();

              parentContext.read<BookingCubit>().cancelAppointment(
                bookingID: bookingID,
              );
            },
            text: "yes,Cancel",
            borderColor: AppColours.textcolor,
            backgroundColor: AppColours.textcolor,
            borderRadius: BorderRadius.circular(50),
            textStyle: AppTextStyles.georgiaH2.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
            size: Size(MediaQuery.sizeOf(context).width, 48.h),
          ),
        ],
      ),
    );
  }
}

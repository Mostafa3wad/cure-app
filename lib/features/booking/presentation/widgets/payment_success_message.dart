import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/core/widgets/app_custom_button.dart';
import 'package:cure_app/features/booking/domain/entities/create_booking_entity.dart';
import 'package:cure_app/features/booking/presentation/pages/appointment_details.dart';
import 'package:cure_app/features/booking/presentation/view%20model/Booking%20Cubit/booking_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class PaymentSuceessMessage extends StatelessWidget {
  const PaymentSuceessMessage({
    super.key,
    this.doctorName,
    required this.date,
    required this.time,
    required this.bookingCubit,
    required this.doctorID,
    required this.bookingEntity,
    required this.selectedDate,
  });
  final String? doctorName;
  final ValueNotifier<DateTime> selectedDate;
  final String date, time;
  final BookingCubit bookingCubit;
  final int doctorID;
  final CreateBookingEntity bookingEntity;
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(48),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(AppAssets.paymentSuccess),
          const SizedBox(height: 24),
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                "Congratulations!",
                style: AppTextStyles.georgiaH3.copyWith(
                  color: AppColours.textcolor,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            "Your appointment with ${(doctorName != null) ? "Dr. $doctorName" : ""} is confirmed for $date, at $time.",
            style: AppTextStyles.montserratCaption.copyWith(
              color: const Color(0xff6B7280),
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 30),
          AppCustomButton(
            onPressed: () {
              // Navigate to Home Page or Booking
              Navigator.of(context).popUntil((route) => route.isFirst);

            },
            text: "Done",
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
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
              Navigator.pop(context);
              Navigator.pop(context);
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) {
                    return AppointmentDetails(
                      booking: bookingEntity,
                      selectedDate: selectedDate,
                    );
                  },
                ),
              );
            },
            child: Text(
              "Edit your appointment ",
              style: AppTextStyles.montserratCaption.copyWith(
                color: const Color(0xff6B7280),
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

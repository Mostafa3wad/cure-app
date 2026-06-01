import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/widgets/app_custom_button.dart';
import 'package:cure_app/features/Doctors/domain/entities/available_slot_entity.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_details_entity.dart';
import 'package:cure_app/features/Doctors/presentation/widgets/doctor_details_nav_bar.dart';
import 'package:cure_app/features/booking/presentation/pages/book_appointment.dart';
import 'package:cure_app/features/booking/presentation/view%20model/Booking%20Cubit/booking_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';

class DoctorDetailsNavBarBlocBuilder extends StatelessWidget {
  const DoctorDetailsNavBarBlocBuilder({
    super.key,
    required this.widget,
    required this.bookingCubit,
    required this.doctor,
    required this.slot,
    required this.isStripe,
    required this.isCash,
  });

  final BookAppointment widget;
  final BookingCubit bookingCubit;
  final DoctorDetailsEntity doctor;
  final ValueNotifier<AvailableSlotEntity?> slot;
  final bool isStripe;
  final bool isCash;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BookingCubit, BookingState>(
      buildWhen: (previous, current) {
        return current is ShowTimesState ||
            current is GetSlotsSuccess ||
            current is SelectedDaySuccess ||
            current is ShowPaymentMethods;
      },

      builder: (context, state) {
        return DoctorDetailsNavBar(
          isFavorite: widget.isFavorite,
          customButton: AppCustomButton(
            size: Size(MediaQuery.sizeOf(context).width, 44.h),
            onPressed: () {
              if (doctor.availableSlots!.isNotEmpty) {
                if (state is ShowPaymentMethods) {
                  if (!isCash) {
                    context.read<BookingCubit>().createBooking(
                      doctorId: doctor.id!,
                      slotId: slot.value!.id!,
                      amount: doctor.pricePerHour!,
                      appointmentAt: slot.value!.dateTime!,
                      isStripe: isStripe,
                      isCash: false,
                    );
                  } else {
                    context.read<BookingCubit>().createBooking(
                      doctorId: doctor.id!,
                      slotId: slot.value!.id!,
                      amount: doctor.pricePerHour!,
                      appointmentAt: slot.value!.dateTime!,
                      isStripe: false,
                      isCash: true,
                    );
                  }
                } else if (bookingCubit.date != null &&
                    bookingCubit.time != null) {
                  bookingCubit.showPaymentMethods();
                } else if (state is GetSlotsSuccess &&
                    bookingCubit.date == null) {
                  Fluttertoast.showToast(
                    msg: "Please Select Date",
                    toastLength: Toast.LENGTH_SHORT,
                    gravity: ToastGravity.BOTTOM,
                    timeInSecForIosWeb: 1,
                    backgroundColor: const Color(0xffFFCDD2),
                    textColor: Colors.black,
                    fontSize: 16.sp,
                  );
                } else if (state is SelectedDaySuccess &&
                    bookingCubit.time == null) {
                  Fluttertoast.showToast(
                    msg: "Please Select Time",
                    toastLength: Toast.LENGTH_SHORT,
                    gravity: ToastGravity.BOTTOM,
                    timeInSecForIosWeb: 1,
                    backgroundColor: const Color(0xffFFCDD2),
                    textColor: Colors.black,
                    fontSize: 16.sp,
                  );
                }
              } else {
                Fluttertoast.showToast(
                  msg: "The doctor is not available ",
                  toastLength: Toast.LENGTH_SHORT,
                  gravity: ToastGravity.BOTTOM,
                  timeInSecForIosWeb: 1,
                  backgroundColor: AppColours.bordercolor,
                  textColor: Colors.black,
                  fontSize: 16.sp,
                );
              }
            },
            text:
                (state is ShowTimesState ||
                    state is SelectedDaySuccess ||
                    state is GetSlotsSuccess)
                ? doctor.availableSlots!.isEmpty
                      ? "Docotr not available"
                      : "Continue to Pay"
                : "Pay",
            textStyle: AppTextStyles.montserratButtonMedium.copyWith(
              color: Colors.white,
            ),
            backgroundColor: doctor.availableSlots!.isEmpty
                ? AppColours.naturalcolor
                : null,
            borderColor: doctor.availableSlots!.isEmpty
                ? AppColours.naturalcolor
                : null,
          ),
        );
      },
    );
  }
}

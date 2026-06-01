import 'package:cached_network_image/cached_network_image.dart';
import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/utils/app_dialogs.dart';
import 'package:cure_app/features/Home/presentation/view%20models/Home%20Cubit/home_cubit.dart';
import 'package:cure_app/features/booking/domain/entities/create_booking_entity.dart';
import 'package:cure_app/features/booking/presentation/pages/appointment_details.dart';
import 'package:cure_app/features/booking/presentation/view%20model/Booking%20Cubit/booking_cubit.dart';
import 'package:cure_app/features/booking/presentation/widgets/cancel_warning_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart' show SvgPicture;
import 'package:intl/intl.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../payment/presentation/widgets/custom_button.dart';

class BookingCard extends StatelessWidget {
  final CreateBookingEntity booking;
  const BookingCard({
    super.key,
    required this.booking,
    required this.selectedDate,
  });
  final ValueNotifier<DateTime> selectedDate;

  @override
  Widget build(BuildContext context) {
    final Color statusColor = booking.status == 'Upcoming'
        ? Colors.blue
        : booking.status == 'Completed'
        ? Colors.green
        : Colors.red;

    return Card(
      color: AppColours.backgroundcolor,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Image.asset(
                  "assets/images/calendar.png",
                  color: AppColours.blackColor,
                  height: 16.h,
                  width: 16.w,
                ),
                SizedBox(width: 6.w),
                Expanded(
                  child: Text(
                    '${DateFormat('EEEE, MMMM d').format(DateTime.parse(booking.appointmentAt!))} - ${DateFormat('hh:mm a').format(DateTime.parse(booking.appointmentAt!))}}',
                    style: AppTextStyles.montserratSmallCaption.copyWith(
                      color: AppColours.blackColor,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(width: 114.w),
                Text(
                  booking.status ?? "",
                  style: AppTextStyles.montserratCaption.copyWith(
                    color: statusColor,
                  ),
                ),
              ],
            ),
            const Divider(),
            const SizedBox(height: 8),
            Row(
              children: [
                CircleAvatar(
                  radius: (95.r) / 2,
                  backgroundColor: Colors.grey.shade200,
                  child:
                      (booking.doctorImg != null &&
                          booking.doctorImg!.isNotEmpty &&
                          booking.doctorImg!.startsWith("http"))
                      ? booking.doctorImg!.endsWith(".svg")
                            ? SvgPicture.network(booking.doctorImg!)
                            : CachedNetworkImage(
                                imageUrl: booking.doctorImg!,
                                placeholder: (context, url) =>
                                    LoadingAnimationWidget.threeArchedCircle(
                                      color: Colors.white,
                                      size: 25,
                                    ),
                                errorWidget: (context, url, error) => Icon(
                                  Icons.person,
                                  color: Colors.black,
                                  size: 50.r,
                                ),
                              )
                      : Icon(Icons.person, size: 50.r, color: Colors.black),
                ),
                SizedBox(width: 8.w),
                Column(
                  children: [
                    Text(
                      booking.doctorName ?? "",
                      style: AppTextStyles.georgiaButton.copyWith(
                        color: AppColours.blackColor,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      booking.doctorSpeciality ?? "",
                      style: AppTextStyles.montserratCaption.copyWith(
                        color: AppColours.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Image.asset(
                  "assets/images/Location.png",
                  color: AppColours.blackColor,
                  height: 20.h,
                  width: 20.w,
                ),
                Text(
                  '12 El-Nasr Street, Cairo, Egypt',
                  style: AppTextStyles.montserratSmallCaption.copyWith(
                    color: AppColours.grey,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            BlocConsumer<BookingCubit, BookingState>(
              buildWhen: (previous, current) {
                return current is CancelBookingSuccess ||
                    current is CancelBookingLoading ||
                    current is CancelBookingFailure;
              },
              listener: (builderContext, state) {
                if (state is CancelBookingSuccess) {
                  if (Navigator.canPop(builderContext)) {
                    Navigator.pop(builderContext);
                  }
                  AppDialogs.showSuccessSnackbar(
                    builderContext,
                    message: "Your Appointment is Cancelled Successfully.",
                  );

                  builderContext.read<BookingCubit>().searchBooking(
                    date: DateFormat(
                      'yyyy-MM-dd',
                    ).format(builderContext.read<HomeCubit>().lastDate?? DateTime.now()),
                  );
                } else if (state is CancelBookingLoading) {
                  if (Navigator.canPop(builderContext)) {
                    Navigator.pop(builderContext);
                  }
                  AppDialogs.showLoadingDialog(builderContext);
                } else if (state is CancelBookingFailure) {
                  if (Navigator.canPop(builderContext)) {
                    Navigator.pop(builderContext);
                  }
                  AppDialogs.showErrorDialog(
                    builderContext,
                    message: state.message,
                  );
                }
              },

              builder: (builderContext, state) {
                if (booking.status != 'Cancelled') {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return CancelWarningMessage(
                                parentContext: builderContext,
                                bookingID: booking.id!,
                              );
                            },
                          );
                        },
                        title: 'Cancel',
                        height: 40.h,
                        width: 170.w,
                        buttoncolor: AppColours.backgroundcolor,
                        textcolor: AppColours.grey,
                        bordercolor: AppColours.grey,
                      ),
                      CustomButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) {
                                return AppointmentDetails(
                                  booking: booking,
                                  selectedDate: selectedDate,
                                );
                              },
                            ),
                          );
                        },
                        title: 'Reschedule',
                        height: 40.h,
                        width: (booking.status != 'Cancelled')
                            ? 170.w
                            : MediaQuery.sizeOf(context).width,
                        buttoncolor: AppColours.infocolor,
                        textcolor: AppColours.backgroundcolor,
                      ),
                    ],
                  );
                } else {
                  return CustomButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) {
                            return AppointmentDetails(
                              booking: booking,
                              selectedDate: selectedDate,
                            );
                          },
                        ),
                      );
                    },
                    title: 'Reschedule',
                    height: 40.h,
                    width: (booking.status != 'Cancelled')
                        ? 170.w
                        : MediaQuery.sizeOf(context).width,
                    buttoncolor: AppColours.infocolor,
                    textcolor: AppColours.backgroundcolor,
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

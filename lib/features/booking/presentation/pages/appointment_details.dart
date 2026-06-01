import 'package:cached_network_image/cached_network_image.dart';
import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/utils/app_dialogs.dart';
import 'package:cure_app/features/Doctors/domain/entities/available_slot_entity.dart';
import 'package:cure_app/features/Home/presentation/view%20models/Home%20Cubit/home_cubit.dart';
import 'package:cure_app/features/booking/domain/entities/create_booking_entity.dart';
import 'package:cure_app/features/booking/presentation/view%20model/Booking%20Cubit/booking_cubit.dart';
import 'package:cure_app/features/booking/presentation/widgets/calender_section.dart';
import 'package:cure_app/features/booking/presentation/widgets/cancel_warning_message.dart';
import 'package:cure_app/features/booking/presentation/widgets/selected_time_slots_list.dart';
import 'package:cure_app/features/payment/presentation/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class AppointmentDetails extends StatefulWidget {
  final CreateBookingEntity booking;
  final ValueNotifier<DateTime> selectedDate;
  const AppointmentDetails({
    super.key,
    required this.booking,
    required this.selectedDate,
  });

  @override
  State<AppointmentDetails> createState() => _AppointmentDetailsState();
}

class _AppointmentDetailsState extends State<AppointmentDetails> {
  late BookingCubit bookingCubit;
  ValueNotifier<AvailableSlotEntity?> slot = ValueNotifier(null);
  late List<AvailableSlotEntity> allSlotsInDay;

  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  bool _isCalendarVisible = true;
  @override
  void initState() {
    bookingCubit = context.read<BookingCubit>();
    super.initState();
    bookingCubit.getAvailableSlots(doctorID: widget.booking.doctorId!);
  }

  void updateSelectedDay(DateTime day, DateTime focused) {
    setState(() {
      _selectedDay = day;
      _focusedDay = focused;
      _isCalendarVisible = false;
    });
    bookingCubit.date = day;
    bookingCubit.selectDaySuccess(slots: allSlotsInDay);
  }

  void toggleCalendar() {
    setState(() {
      _isCalendarVisible = !_isCalendarVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    final Color statusColor = widget.booking.status == 'Upcoming'
        ? Colors.blue
        : widget.booking.status == 'Completed'
        ? Colors.green
        : Colors.red;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              backgroundColor: Colors.white,
              surfaceTintColor: Colors.white,
              pinned: true,
              title: Text(
                'Your Appointment',
                style: AppTextStyles.georgiaSubheading,
              ),
            ),

            // TOP CONTENT (Date, doctor info)
            SliverPadding(
              padding: const EdgeInsets.all(14),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ---------------- DATE ROW ----------------
                    Row(
                      children: [
                        Image.asset(
                          "assets/images/calendar.png",
                          color: AppColours.blackColor,
                          height: 16,
                          width: 16,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            '${DateFormat('EEEE, MMM d').format(DateTime.parse(widget.booking.appointmentAt!))} - '
                            '${DateFormat('hh:mm a').format(DateTime.parse(widget.booking.appointmentAt!))}',
                            style: AppTextStyles.montserratSmallCaption
                                .copyWith(color: AppColours.blackColor),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 20),
                        Text(
                          widget.booking.status ?? "",
                          style: AppTextStyles.montserratCaption.copyWith(
                            color: statusColor,
                          ),
                        ),
                      ],
                    ),

                    const Divider(),
                    const SizedBox(height: 8),

                    // ---------------- DOCTOR INFO ----------------
                    Row(
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadiusGeometry.only(
                            topLeft: Radius.circular(15),
                            bottomLeft: Radius.circular(15),
                          ),
                          child: widget.booking.doctorImg == null
                              ? null
                              : CachedNetworkImage(
                                  imageUrl: widget.booking.doctorImg ?? "",
                                  width: 70.w,
                                  height: 70.h,
                                  fit: BoxFit.cover,
                                  errorWidget: (context, url, error) =>
                                      Icon(Icons.person, size: 70.r),
                                  placeholder: (context, url) =>
                                      LoadingAnimationWidget.threeArchedCircle(
                                        color: Colors.white,
                                        size: 25,
                                      ),
                                ),
                        ),
                        const SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.booking.doctorName ?? "",
                              style: AppTextStyles.georgiaButton.copyWith(
                                color: AppColours.blackColor,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              widget.booking.doctorSpeciality ?? "",
                              style: AppTextStyles.montserratCaption.copyWith(
                                color: AppColours.grey,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),

            // ---------------- CALENDAR SECTION ----------------
            SliverToBoxAdapter(
              child: BlocConsumer<BookingCubit, BookingState>(
                buildWhen: (previous, current) =>
                    current is SelectedDaySuccess ||
                    current is GetSlotsSuccess ||
                    current is GetSlotsLoading ||
                    current is GetSlotsFailure ,
                listenWhen: (previous, current) {
                  return current is RescheduleBookingLoading ||
                      current is RescheduleBookingFailure ||
                      current is RescheduleBookingSuccess;
                },
                listener: (context, state) {
                  if (state is RescheduleBookingLoading) {
                    AppDialogs.showLoadingDialog(context);
                  } else if (state is RescheduleBookingFailure) {
                    Navigator.pop(context);
                    AppDialogs.showErrorDialog(context, message: state.message);
                  } else if (state is RescheduleBookingSuccess) {
                    Navigator.pop(context);
                    Navigator.pop(context);
                    context.read<HomeCubit>().lastDate = DateTime.parse(
                      state.booking.appointmentAt!,
                    );
                    widget.selectedDate.value = context
                        .read<HomeCubit>()
                        .lastDate!;
                    context.read<BookingCubit>().searchBooking(
                      date: DateFormat(
                        'yyyy-MM-dd',
                      ).format(context.read<HomeCubit>().lastDate!),
                    );
                    AppDialogs.showSuccessSnackbar(
                      context,
                      message: "Booking rescheduled successfully.",
                    );
                  }
                },
                builder: (context, state) {
                  if (state is GetSlotsSuccess || state is SelectedDaySuccess) {
                    allSlotsInDay = state is GetSlotsSuccess
                        ? state.slots
                        : (state as SelectedDaySuccess).slots;

                    return CalendarSection(
                      slots: allSlotsInDay,
                      bookingCubit: bookingCubit,
                      selectedDay: _selectedDay,
                      isCalendarVisible: _isCalendarVisible,
                      focusedDay: _focusedDay,
                      toggleCalendar: toggleCalendar,
                      onDaySelected: updateSelectedDay,
                    );
                  } else {
                    return const TableCalendarShimmer();
                  }
                },
              ),
            ),

            // ---------------- TIME SELECTION ----------------
            SliverPadding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              sliver: SliverToBoxAdapter(
                child: BlocBuilder<BookingCubit, BookingState>(
                  buildWhen: (previous, current) =>
                      current is GetSlotsSuccess ||
                      current is SelectedDaySuccess,
                  builder: (context, state) {
                    if (state is SelectedDaySuccess) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Select Time",
                            style: AppTextStyles.georgiaSubheading.copyWith(
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Center(
                            child: SelectedTimeSlotsList(
                              list: state.slots,
                              slotNotifier: slot,
                              bookingCubit: bookingCubit,
                            ),
                          ),
                        ],
                      );
                    } else {
                      return const SizedBox();
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          MediaQuery.paddingOf(context).bottom,
        ),
        child: BlocConsumer<BookingCubit, BookingState>(
          buildWhen: (previous, current) =>
              current is CancelBookingSuccess ||
              current is CancelBookingLoading ||
              current is CancelBookingFailure,
          // current is RescheduleBookingLoading ||
          // current is RescheduleBookingFailure ||
          // current is RescheduleBookingSuccess,
          listener: (context, state) {
            if (state is CancelBookingSuccess) {
              Navigator.pop(context);
              AppDialogs.showSuccessSnackbar(
                context,
                message: "Your Appointment is Cancelled Successfully.",
              );
            }
          },
          builder: (context, state) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.booking.status != 'Cancelled')
                  CustomButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (_) => CancelWarningMessage(
                          parentContext: context,
                          bookingID: widget.booking.id!,
                        ),
                      );
                    },
                    title: "Cancel",
                    height: 40,
                    width: MediaQuery.sizeOf(context).width,
                    buttoncolor: AppColours.backgroundcolor,
                    textcolor: AppColours.grey,
                    bordercolor: AppColours.grey,
                  ),

                const SizedBox(height: 16),

                CustomButton(
                  onPressed: () {
                    bookingCubit.rescheduleAppointment(
                      bookingID: widget.booking.id!,
                      appointmentAt: combineDateAndTime(
                        _selectedDay!,
                        bookingCubit.time!,
                      ),
                    );
                  },
                  title: 'Reschedule',
                  height: 40,
                  width: MediaQuery.sizeOf(context).width,
                  buttoncolor: AppColours.infocolor,
                  textcolor: AppColours.backgroundcolor,
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  String formatDate(DateTime date) {
    return DateFormat('EEEE, MMMM d').format(date);
  }

  String combineDateAndTime(DateTime selectedDay, String timeString) {
    final timeFormat = DateFormat("hh:mm a");
    final parsedTime = timeFormat.parse(timeString);

    final combined = DateTime(
      selectedDay.year,
      selectedDay.month,
      selectedDay.day,
      parsedTime.hour,
      parsedTime.minute,
    );

    return DateFormat("yyyy-MM-dd'T'HH:mm:ss").format(combined);
  }
}

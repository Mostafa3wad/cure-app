import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/utils/app_dialogs.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/features/Doctors/domain/entities/available_slot_entity.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_details_entity.dart';
import 'package:cure_app/features/Doctors/presentation/widgets/doctor_verified_image.dart';
import 'package:cure_app/features/Home/presentation/view%20models/Home%20Cubit/home_cubit.dart';
import 'package:cure_app/features/booking/presentation/pages/online_payment_page.dart';
import 'package:cure_app/features/booking/presentation/view%20model/Booking%20Cubit/booking_cubit.dart';
import 'package:cure_app/features/booking/presentation/widgets/doctor_details_nav_bar_bloc_builder.dart';
import 'package:cure_app/features/booking/presentation/widgets/payment_method_section.dart';
import 'package:cure_app/features/booking/presentation/widgets/payment_success_message.dart';
import 'package:cure_app/features/booking/presentation/widgets/selected_time_slots_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import '../../../Doctors/presentation/widgets/doctor_info_card.dart';
import '../widgets/calender_section.dart';

class BookAppointment extends StatefulWidget {
  const BookAppointment({
    super.key,
    required this.doctor,
    required this.isFavorite,
  });
  final DoctorDetailsEntity doctor;
  final bool isFavorite;
  @override
  State<BookAppointment> createState() => _BookAppointmentState();
}

class _BookAppointmentState extends State<BookAppointment> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  bool _isCalendarVisible = true;
  String selectedPaymentMethod = "Credit Card";
  late BookingCubit bookingCubit;
  ValueNotifier<AvailableSlotEntity?> slot = ValueNotifier(null);
  late List<AvailableSlotEntity> allSlotsInDay;
  @override
  void initState() {
    bookingCubit = context.read<BookingCubit>();
    //bookingCubit.showDays();
    super.initState();
    bookingCubit.getAvailableSlots(doctorID: widget.doctor.id!);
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

  void updatePaymentMethod(String method) {
    setState(() {
      selectedPaymentMethod = method;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        title: Text('Book Appointment', style: AppTextStyles.georgiaH3),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new),
        ),
      ),
      bottomNavigationBar: DoctorDetailsNavBarBlocBuilder(
        isStripe:
            selectedPaymentMethod == "Credit Card" &&
            selectedPaymentMethod != "Cash",
        isCash: selectedPaymentMethod == "Cash",
        doctor: widget.doctor,
        slot: slot,
        widget: widget,
        bookingCubit: bookingCubit,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 16.h),
                  Row(
                    children: [
                      DoctorVerifiedImage(doctor: widget.doctor),
                      const SizedBox(width: 16),
                      Expanded(
                        child: DoctorInfoCard(
                          isFavorite: widget.isFavorite,
                          doctor: widget.doctor,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 25.h),
                ],
              ),
            ),

            BlocConsumer<BookingCubit, BookingState>(
              buildWhen: (previous, current) {
                return current is SelectedDaySuccess ||
                    current is ShowTimesState ||
                    current is ShowPaymentMethods ||
                    current is GetSlotsFailure ||
                    current is GetSlotsSuccess ||
                    current is GetSlotsLoading;
              },
              listener: (context, state) {
                if (state is CreateBookingLoading) {
                  AppDialogs.showLoadingDialog(context);
                } else if (state is CreateBookingFailure) {
                  Navigator.pop(context);
                  AppDialogs.showErrorDialog(context, message: state.message);
                } else if (state is CreateBookingSuccess &&
                    selectedPaymentMethod == "Cash") {
                  Navigator.pop(context);
                  context.read<HomeCubit>().lastDate = bookingCubit.date!;
                  showDialog(
                    context: context,
                    builder: (context) {
                      return PaymentSuceessMessage(
                        selectedDate: ValueNotifier(_selectedDay!),
                        bookingEntity: state.bookingDetails,
                        doctorID: widget.doctor.id!,
                        bookingCubit: bookingCubit,
                        doctorName: widget.doctor.fullName!,
                        date: DateFormat(
                          'EEEE, MMMM d',
                        ).format(bookingCubit.date!),
                        time: bookingCubit.time!,
                      );
                    },
                  );
                }
                // i mean here Stripe or PayPal
                else if (state is CreateBookingSuccess &&
                    selectedPaymentMethod != "Cash") {
                  Navigator.pop(context);
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) {
                        return OnlinePaymentPage(
                          selectedDate: ValueNotifier(_selectedDay!),

                          bookingCubit: bookingCubit,
                          bookingDetails: state.bookingDetails,
                        );
                      },
                    ),
                  );
                }
              },
              builder: (context, state) {
                if (state is GetSlotsLoading) {
                  return const SliverToBoxAdapter(
                    child: TableCalendarShimmer(),
                  );
                } else if (state is GetSlotsSuccess ||
                    state is SelectedDaySuccess) {
                  allSlotsInDay = state is GetSlotsSuccess
                      ? (state).slots
                      : state is SelectedDaySuccess
                      ? state.slots
                      : [];
                  return SliverToBoxAdapter(
                    child: CalendarSection(
                      slots: allSlotsInDay,
                      bookingCubit: bookingCubit,
                      selectedDay: _selectedDay,
                      isCalendarVisible: _isCalendarVisible,
                      focusedDay: _focusedDay,
                      toggleCalendar: toggleCalendar,
                      onDaySelected: updateSelectedDay,
                    ),
                  );
                } else {
                  return SliverToBoxAdapter(
                    child: FittedBox(
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            AppAssets.iconsBookingIcon,
                            colorFilter: const ColorFilter.mode(
                              AppColours.primarycolor,
                              BlendMode.srcIn,
                            ),
                            height: 20.r,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "${formatDate(bookingCubit.date!)} - ${bookingCubit.time}",
                          ),
                          TextButton(
                            onPressed: () {
                              bookingCubit.getAvailableSlots(
                                doctorID: widget.doctor.id!,
                              );
                            },
                            child: Text(
                              "Reschedule",
                              style: AppTextStyles.montserratCaption.copyWith(
                                color: AppColours.primarycolor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }
              },
            ),
            SliverToBoxAdapter(child: SizedBox(height: 40.h)),
            BlocBuilder<BookingCubit, BookingState>(
              buildWhen: (previous, current) {
                return current is GetSlotsFailure ||
                    current is GetSlotsLoading ||
                    current is GetSlotsSuccess ||
                    current is SelectedDaySuccess ||
                    current is ShowPaymentMethods;
              },
              builder: (context, state) {
                if (state is SelectedDaySuccess) {
                  allSlotsInDay = state.slots;
                  return SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Select Time",
                          style: AppTextStyles.georgiaSubheading.copyWith(
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(height: 12.h),
                        Center(
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 20),
                            child: SelectedTimeSlotsList(
                              list: state.slots,
                              slotNotifier: slot,
                              // list:
                              //     widget.doctor.availableSlots
                              //         ?
                              //     [],
                              bookingCubit: bookingCubit,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                } else if (state is ShowPaymentMethods) {
                  return SliverFillRemaining(
                    hasScrollBody: false,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: PaymentMethodSection(
                        selectedPaymentMethod: selectedPaymentMethod,
                        onSelectMethod: updatePaymentMethod,
                      ),
                    ),
                  );
                } else {
                  return const SliverToBoxAdapter(child: SizedBox());
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  String formatDate(DateTime date) {
    return DateFormat('EEEE, MMMM d').format(date);
  }
}

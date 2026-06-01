import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/core/widgets/lottie_error.dart';
import 'package:cure_app/features/Home/presentation/view%20models/Home%20Cubit/home_cubit.dart';
import 'package:cure_app/features/booking/presentation/view%20model/Booking%20Cubit/booking_cubit.dart';
import 'package:cure_app/features/booking/presentation/widgets/booking_card_shimmer.dart';
import 'package:cure_app/features/booking/presentation/widgets/empty_bookings.dart';
import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../widgets/booking_card.dart';

class MyBookingScreen extends StatefulWidget {
  const MyBookingScreen({super.key});

  @override
  State<MyBookingScreen> createState() => _MyBookingScreenState();
}

class _MyBookingScreenState extends State<MyBookingScreen> {
  int selectedIndex = 0;
  ValueNotifier<DateTime> selectedDate = ValueNotifier<DateTime>(
    DateTime.now(),
  );
  @override
  void dispose() {
    selectedDate.dispose();
    super.dispose();
  }

  @override
  void initState() {
    if (context.read<HomeCubit>().lastDate != null) {
      selectedDate.value = context.read<HomeCubit>().lastDate!;
    }
    context.read<BookingCubit>().searchBooking(
      date: DateFormat('yyyy-MM-dd').format(selectedDate.value),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        surfaceTintColor: Colors.white,
        backgroundColor: Colors.white,
        title: Text('My Booking', style: AppTextStyles.georgiaSubheading),
      ),
      body: Column(
        children: [
          ValueListenableBuilder(
            valueListenable: selectedDate,
            builder: (context, value, child) {
              return EasyTheme(
                data: EasyTheme.of(context).copyWithState(
                  selectedCurrentDayTheme: DayThemeData(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    border: const BorderSide(color: AppColours.primarycolor),
                    backgroundColor: AppColours.primarycolor,
                  ),
                  selectedDayTheme: DayThemeData(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    backgroundColor: AppColours.primarycolor,
                  ),
                  unselectedDayTheme: DayThemeData(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    backgroundColor: AppColours.backgroundsecondarycolor,
                  ),
                  disabledDayTheme: DayThemeData(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    backgroundColor: Colors.grey.shade100,
                  ),
                ),
                child: EasyDateTimeLinePicker(
                  itemExtent: 60.w,
                  timelineOptions: TimelineOptions(height: 60.h),
                  focusedDate: selectedDate.value,
                  currentDate: selectedDate.value,
                  firstDate: DateTime(2024, 3, 18),
                  lastDate: DateTime(2030, 3, 18),

                  onDateChange: (date) {
                    if (date != selectedDate.value) {
                      selectedDate.value = date;
                      context.read<BookingCubit>().searchBooking(
                        date: DateFormat(
                          'yyyy-MM-dd',
                        ).format(selectedDate.value),
                      );
                    }
                  },
                ),
              );
            },
          ),
          SizedBox(height: 20.h),
          BlocBuilder<BookingCubit, BookingState>(
            builder: (context, state) {
              if (state is SearchBookingSuccess) {
                if (state.bookings.isEmpty) {
                  return const Expanded(child: EmptyBookings());
                } else {
                  return Expanded(
                    child: ListView.builder(
                      itemCount: state.bookings.length,
                      itemBuilder: (context, index) {
                        final booking = state.bookings[index];
                        return BookingCard(booking: booking , selectedDate: selectedDate,);
                      },
                    ),
                  );
                }
              } else if (state is SearchBookingFailure) {
                return Expanded(
                  child: LottieErrorLarge(
                    title: state.message,
                    lottieImage: AppAssets.failed,
                  ),
                );
              } else {
                return Expanded(
                  child: ListView.builder(
                    itemCount: 7,
                    itemBuilder: (context, index) {
                      return const BookingCardShimmer();
                    },
                  ),
                );
              }
            },
            buildWhen: (previous, current) {
              return current is SearchBookingFailure ||
                  current is SearchBookingLoading ||
                  current is SearchBookingSuccess;
            },
          ),
        ],
      ),
    );
  }
}

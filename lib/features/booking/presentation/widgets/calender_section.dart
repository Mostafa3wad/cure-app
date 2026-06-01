import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/features/Doctors/domain/entities/available_slot_entity.dart';
import 'package:cure_app/features/booking/presentation/view%20model/Booking%20Cubit/booking_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';

class CalendarSection extends StatefulWidget {
  final DateTime focusedDay;
  final DateTime? selectedDay;
  final bool isCalendarVisible;
  final VoidCallback toggleCalendar;
  final Function(DateTime, DateTime) onDaySelected;
  final BookingCubit bookingCubit;
  //final DoctorDetailsEntity doctor;
  final List<AvailableSlotEntity> slots;
  const CalendarSection({
    super.key,
    required this.focusedDay,
    required this.selectedDay,
    required this.isCalendarVisible,
    required this.toggleCalendar,
    required this.onDaySelected,
    required this.bookingCubit,
    //required this.doctor,
    required this.slots,
  });

  @override
  State<CalendarSection> createState() => _CalendarSectionState();
}

class _CalendarSectionState extends State<CalendarSection> {
  String _formatDate(DateTime date) {
    final weekday = [
      "Monday",
      "Tuesday",
      "Wednesday",
      "Thursday",
      "Friday",
      "Saturday",
      "Sunday",
    ][date.weekday - 1];
    final month = [
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December",
    ][date.month - 1];
    widget.bookingCubit.date = date;
    return "$weekday, $month ${date.day}";
  }

  List<DateTime> availableDates = [];
  bool datesISNull = true;
  @override
  void initState() {
    super.initState();
    for (AvailableSlotEntity day in widget.slots) {
      if (day.dateTime != null) {
        var date = getDateSeparted(date: day.dateTime!);
        availableDates.add(DateTime(date.year, date.month, date.day));
        datesISNull = false;
      }
    }
    if (datesISNull) {
      availableDates = [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Select a day",
          style: AppTextStyles.georgiaSubheading.copyWith(
            color: AppColours.blackColor,
          ),
        ),
        SizedBox(height: 12.h),
        GestureDetector(
          onTap: widget.toggleCalendar,
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.r),
              color: Colors.white,
              border: Border.all(color: AppColours.infocolor),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.calendar_month, color: Colors.black),
                    SizedBox(width: 8.w),
                    Text(
                      widget.selectedDay != null
                          ? _formatDate(widget.selectedDay!)
                          : "Select a date",
                      style: AppTextStyles.montserratButton.copyWith(
                        color: AppColours.blackColor,
                      ),
                    ),
                  ],
                ),
                Icon(
                  widget.isCalendarVisible
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  color: Colors.grey.shade600,
                ),
              ],
            ),
          ),
        ),

        // 📅 Calendar Widget
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: widget.isCalendarVisible
              ? Padding(
                  padding: EdgeInsets.only(top: 12.h),
                  child: TableCalendar(
                    availableGestures: AvailableGestures.horizontalSwipe,
                    firstDay: DateTime.utc(2020),
                    lastDay: DateTime.utc(2030, 12, 31),
                    focusedDay: widget.bookingCubit.date ?? widget.focusedDay,
                    selectedDayPredicate: (day) =>
                        isSameDay(widget.selectedDay, day),
                    onDaySelected: widget.onDaySelected,
                    headerStyle: const HeaderStyle(
                      formatButtonVisible: false,
                      titleCentered: true,
                    ),
                    enabledDayPredicate: (day) {
                      bool isEnabled = availableDates.any(
                        (available) =>
                            available.year == day.year &&
                            available.month == day.month &&
                            available.day == day.day,
                      );
                      return isEnabled;
                    },
                    daysOfWeekStyle: const DaysOfWeekStyle(
                      weekendStyle: TextStyle(color: Colors.grey),
                    ),
                    calendarBuilders: CalendarBuilders(
                      defaultBuilder: (context, day, focusedDay) {
                        // Only highlight your available dates
                        final isAvailable = availableDates.any(
                          (d) =>
                              d.year == day.year &&
                              d.month == day.month &&
                              d.day == day.day,
                        );
                        return Center(
                          child: Text(
                            day.day.toString(),
                            style: TextStyle(
                              color: isAvailable
                                  ? Colors.black
                                  : Colors.grey.shade400,
                            ),
                          ),
                        );
                      },
                    ),
                    calendarStyle: const CalendarStyle(
                      selectedDecoration: BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.circle,
                      ),

                      defaultTextStyle: TextStyle(
                        color: Colors.black,
                      ), // for normal days
                      weekendTextStyle: TextStyle(color: Colors.grey),
                    ),
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }

  ({int year, int month, int day}) getDateSeparted({required String date}) {
    DateTime dateTime = DateTime.parse(date);
    String year = DateFormat('yyyy').format(dateTime); // 2025
    String month = DateFormat('MM').format(dateTime); // 11
    String day = DateFormat('dd').format(dateTime); // 14
    return (
      year: int.parse(year),
      month: int.parse(month),
      day: int.parse(day),
    );
  }
}

class TableCalendarShimmer extends StatelessWidget {
  final int weekRows;
  final double dayCellHeight;
  final double headerHeight;
  final Color baseColor;
  final Color highlightColor;

  const TableCalendarShimmer({
    super.key,
    this.weekRows = 6,
    this.dayCellHeight = 44.0,
    this.headerHeight = 56.0,
    this.baseColor = const Color(0xFFF0F0F0), // lighter than before
    this.highlightColor = const Color(0xFFFAFAFA), // very light shimmer
  });

  @override
  Widget build(BuildContext context) {
    const horizontalPadding = 12.0;
    return Shimmer.fromColors(
      baseColor: baseColor,
      highlightColor: highlightColor,
      period: const Duration(milliseconds: 1800), // slow and calm shimmer
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: 8,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header: month title + chevrons
            Container(
              height: headerHeight * 0.6,
              margin: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  _roundedBox(36, baseColor),
                  const SizedBox(width: 12),
                  Expanded(child: _roundedBox(36, baseColor)),
                  const SizedBox(width: 12),
                  _roundedBox(36, baseColor),
                ],
              ),
            ),

            // Weekday names row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(7, (i) {
                return Expanded(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    height: headerHeight * 0.35,
                    decoration: BoxDecoration(
                      color: baseColor,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                );
              }),
            ),

            const SizedBox(height: 12),

            // Calendar grid (weeks × days)
            Column(
              children: List.generate(weekRows, (row) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    children: List.generate(7, (col) {
                      return Expanded(
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          height: dayCellHeight,
                          decoration: BoxDecoration(
                            color: baseColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Align(
                            alignment: Alignment.center,
                            child: Container(
                              width: dayCellHeight * 0.45,
                              height: dayCellHeight * 0.45,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0),
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _roundedBox(double size, Color color) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(8),
    ),
  );
}

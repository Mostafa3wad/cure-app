import 'package:cure_app/features/Doctors/domain/entities/available_slot_entity.dart';
import 'package:cure_app/features/booking/presentation/view%20model/Booking%20Cubit/booking_cubit.dart';
import 'package:cure_app/features/booking/presentation/widgets/time_slot_container.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SelectedTimeSlotsList extends StatefulWidget {
  const SelectedTimeSlotsList({
    super.key,
    required this.bookingCubit,
    required this.list,
    required this.slotNotifier,
  });
  final BookingCubit bookingCubit;
  final List<AvailableSlotEntity> list;
  final ValueNotifier<AvailableSlotEntity?> slotNotifier;
  @override
  State<SelectedTimeSlotsList> createState() => _SelectedTimeSlotsListState();
}

class _SelectedTimeSlotsListState extends State<SelectedTimeSlotsList> {
  int selectedTimeSlotIndex = -1;
  late List<AvailableSlotEntity> filteredList;
  @override
  void initState() {
    filteredList = widget.list
        .where(
          (slot) => isSameDate(
            DateTime.parse(slot.dateTime!),
            widget.bookingCubit.date!,
          ),
        )
        .toList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      runSpacing: 20,
      spacing: 20,
      children: List.generate(filteredList.length, (index) {
        DateTime time = DateFormat(
          "HH:mm:ss",
        ).parse(filteredList[index].startTime!);
        return InkWell(
          splashColor: Colors.transparent,
          onTap: () {
            if (selectedTimeSlotIndex != index) {
              widget.slotNotifier.value = filteredList[index];
              widget.bookingCubit.time = DateFormat("hh:mm a").format(time);
              setState(() {
                selectedTimeSlotIndex = index;
              });
            }
          },
          child: TimeSlotContainer(
            isSelected: index == selectedTimeSlotIndex,
            time: DateFormat("hh:mm a").format(time),
          ),
        );
      }),
    );
  }

  bool isSameDate(DateTime d1, DateTime d2) {
    final local1 = d1.toLocal();
    final local2 = d2.toLocal();
    return local1.year == local2.year &&
        local1.month == local2.month &&
        local1.day == local2.day;
  }
}

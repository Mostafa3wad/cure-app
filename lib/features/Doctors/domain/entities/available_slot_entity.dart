import 'package:equatable/equatable.dart';

class AvailableSlotEntity extends Equatable {
  final int? id;
  final int? doctorId;
  final dynamic doctor;
  final String? dateTime;
  final String? startTime;
  final String? endTime;
  final bool? isBooked;
  final dynamic books;

  const AvailableSlotEntity({
    required this.id,
    required this.doctorId,
    required this.doctor,
    required this.dateTime,
    required this.startTime,
    required this.endTime,
    required this.isBooked,
    required this.books,
  });

  @override
  List<Object?> get props {
    return [
      id,
      doctorId,
      doctor,
      dateTime,
      startTime,
      endTime,
      isBooked,
      books,
    ];
  }
}

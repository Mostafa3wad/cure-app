import 'package:cure_app/features/Doctors/domain/entities/available_slot_entity.dart';

class AvailableSlotModel extends AvailableSlotEntity {
  const AvailableSlotModel({
    super.id,
    super.doctorId,
    super.doctor,
    super.dateTime,
    super.startTime,
    super.endTime,
    super.isBooked,
    super.books,
  });

  factory AvailableSlotModel.fromJson(Map<String, dynamic> json) {
    return AvailableSlotModel(
      id: json['id'] as int?,
      doctorId: json['doctorId'] as int?,
      doctor: json['doctor'] as dynamic,
      dateTime: json['dateTime'] as String?,
      startTime: json['startTime'] as String?,
      endTime: json['endTime'] as String?,
      isBooked: json['isBooked'] as bool?,
      books: json['books'] as dynamic,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'doctorId': doctorId,
    'doctor': doctor,
    'dateTime': dateTime,
    'startTime': startTime,
    'endTime': endTime,
    'isBooked': isBooked,
    'books': books,
  };

  AvailableSlotEntity toEntity() {
    return AvailableSlotEntity(
      id: id,
      doctorId: doctorId,
      doctor: doctor,
      dateTime: dateTime,
      startTime: startTime,
      endTime: endTime,
      isBooked: isBooked,
      books: books,
    );
  }
}

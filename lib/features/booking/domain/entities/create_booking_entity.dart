import 'package:equatable/equatable.dart';

class CreateBookingEntity extends Equatable {
  final int? id;
  final int? doctorId;
  final String? doctorName;
  final String? doctorSpeciality;
  final String? doctorImg;
  final int? patientId;
  final String? patientName;
  final String? payment;
  final String? status;
  final String? paymentUrl;
  final String? appointmentAt;

  const CreateBookingEntity({
    required this.id,
    required this.doctorId,
    required this.doctorName,
    required this.doctorSpeciality,
    required this.doctorImg,
    required this.patientId,
    required this.patientName,
    required this.payment,
    required this.status,
    required this.paymentUrl,
    required this.appointmentAt,
  });

  @override
  List<Object?> get props {
    return [
      id,
      doctorId,
      doctorName,
      doctorSpeciality,
      doctorImg,
      patientId,
      patientName,
      payment,
      status,
      paymentUrl,
      appointmentAt,
    ];
  }
}

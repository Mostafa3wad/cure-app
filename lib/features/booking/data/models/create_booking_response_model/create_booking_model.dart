import 'package:cure_app/features/booking/domain/entities/create_booking_entity.dart';

class CreateBookingModel extends CreateBookingEntity {
  const CreateBookingModel({
    super.id,
    super.doctorId,
    super.doctorName,
    super.doctorSpeciality,
    super.doctorImg,
    super.patientId,
    super.patientName,
    super.payment,
    super.status,
    super.paymentUrl,
    super.appointmentAt,
  });

  factory CreateBookingModel.fromJson(Map<String, dynamic> json) =>
      CreateBookingModel(
        id: json['id'] as int?,
        doctorId: json['doctorId'] as int?,
        doctorName: json['doctorName'] as String?,
        doctorSpeciality: json['doctorSpeciality'] as String?,
        doctorImg: json['doctorImg'] as String?,
        patientId: json['patientId'] as int?,
        patientName: json['patientName'] as String?,
        payment: json['payment'] as String?,
        status: json['status'] as String?,
        paymentUrl: json['paymentUrl'] as String?,
        appointmentAt: json['appointmentAt'] as String?,
      );

  Map<String, dynamic> toJson() => {
    'id': id,
    'doctorId': doctorId,
    'doctorName': doctorName,
    'doctorSpeciality': doctorSpeciality,
    'doctorImg': doctorImg,
    'patientId': patientId,
    'patientName': patientName,
    'payment': payment,
    'status': status,
    'paymentUrl': paymentUrl,
    'appointmentAt': appointmentAt,
  };

  CreateBookingEntity toEntity() {
    return CreateBookingEntity(
      id: id,
      doctorId: doctorId,
      doctorName: doctorName,
      doctorSpeciality: doctorSpeciality,
      doctorImg: doctorImg,
      patientId: patientId,
      patientName: patientName,
      payment: payment,
      status: status,
      paymentUrl: paymentUrl,
      appointmentAt: appointmentAt,
    );
  }
}

import 'package:equatable/equatable.dart';

class ReviewEntity extends Equatable {
  final int? patientId;
  final int? doctorId;
  final String? patientName;
  final String? doctorName;
  final int? rating;
  final String? comment;
  final String? createdAt;

  const ReviewEntity({
    this.patientId,
    this.doctorName,
    this.doctorId,
    this.patientName,
    this.rating,
    this.comment,
    this.createdAt,
  });

  @override
  List<Object?> get props => [
    patientId,
    doctorId,
    patientName,
    doctorName,
    rating,
    comment,
    createdAt,
  ];
}

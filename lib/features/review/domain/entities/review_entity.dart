import 'package:equatable/equatable.dart';

class ReviewEntity extends Equatable {
  final int? patientId;
  final int? doctorId;
  final String? patientName;
  final String? doctorName;
  final int? rating;
  final String? comment;
  final DateTime? createdAt;

  const ReviewEntity({
    this.patientId,
    this.doctorId,
    this.patientName,
    this.doctorName,
    this.rating,
    this.comment,
    this.createdAt,
  });

  @override
  List<Object?> get props {
    return [
      patientId,
      doctorId,
      patientName,
      doctorName,
      rating,
      comment,
      createdAt,
    ];
  }
}

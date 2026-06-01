import 'package:cure_app/features/Doctors/domain/entities/review_entity.dart';

class ReviewModel extends ReviewEntity {
  const ReviewModel({
    super.patientId,
    super.doctorId,
    super.patientName,
    super.doctorName,
    super.rating,
    super.comment,
    super.createdAt,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) => ReviewModel(
    patientId: json['patientId'] as int?,
    doctorId: json['doctorId'] as int?,
    patientName: json['patientName'] as String?,
    doctorName: json['doctorName'] as String?,
    rating: json['rating'] as int?,
    comment: json['comment'] as String?,
    createdAt: json['createdAt'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'patientId': patientId,
    'doctorId': doctorId,
    'patientName': patientName,
    'doctorName': doctorName,
    'rating': rating,
    'comment': comment,
    'createdAt': createdAt,
  };

  ReviewEntity toEntity() => ReviewEntity(
    comment: comment,
    createdAt: createdAt,
    doctorId: doctorId,
    doctorName: doctorName,
    patientId: patientId,
    patientName: patientName,
    rating: rating,
  );
}

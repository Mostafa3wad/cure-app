import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/Doctors/domain/entities/review_entity.dart';
import 'package:dartz/dartz.dart';

abstract class ReviewsRepository {
  Future<Either<Failure, ReviewEntity>> addReview({
    required int doctorID,
    required num rating,
    required String comment,
  });
  Future<Either<Failure, ReviewEntity>> editReview({
    required int doctorID,
    required num rating,
    required String comment,
  });
  Future<Either<Failure, String>> deleteReview({
    required int doctorID,
    required num rating,
    required String comment,
    required int patientID,
  });
}

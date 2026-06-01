import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/review/domain/repositories/reviews_repository.dart';
import 'package:dartz/dartz.dart';

class DeleteReviewUseCase {
  final ReviewsRepository repo;

  DeleteReviewUseCase({required this.repo});
  Future<Either<Failure, String>> deleteReviewUseCase({
    required int doctorID,
    required num rating,
    required String comment,
    required int patientID,
  }) async {
    return await repo.deleteReview(
      comment: comment,
      doctorID: doctorID,
      rating: rating,
      patientID: patientID,
    );
  }
}

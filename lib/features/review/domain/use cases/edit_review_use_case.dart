import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/Doctors/domain/entities/review_entity.dart';
import 'package:cure_app/features/review/domain/repositories/reviews_repository.dart';
import 'package:dartz/dartz.dart';

class EditReviewUseCase {
  final ReviewsRepository repo;

  EditReviewUseCase({required this.repo});
  Future<Either<Failure, ReviewEntity>> editReviewUseCase({
    required int doctorID,
    required num rating,
    required String comment,
  }) async {
    return await repo.editReview(
      comment: comment,
      doctorID: doctorID,
      rating: rating,
    );
  }
}

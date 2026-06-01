import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/Doctors/domain/entities/review_entity.dart';
import 'package:cure_app/features/review/domain/repositories/reviews_repository.dart';
import 'package:dartz/dartz.dart';

class AddReviewUseCase {
  final ReviewsRepository repo;

  AddReviewUseCase({required this.repo});
  Future<Either<Failure, ReviewEntity>> addReviewUseCase({
    required int doctorID,
    required num rating,
    required String comment,
  }) async {
    return await repo.addReview(
      comment: comment,
      doctorID: doctorID,
      rating: rating,
    );
  }
}

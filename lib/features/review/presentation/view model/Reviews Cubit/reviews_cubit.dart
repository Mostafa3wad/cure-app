import 'package:bloc/bloc.dart';
import 'package:cure_app/features/Doctors/domain/entities/review_entity.dart';
import 'package:cure_app/features/review/domain/use%20cases/add_review_use_case.dart';
import 'package:cure_app/features/review/domain/use%20cases/delete_review_use_case.dart';
import 'package:cure_app/features/review/domain/use%20cases/edit_review_use_case.dart';
import 'package:equatable/equatable.dart';

part 'reviews_state.dart';

class ReviewsCubit extends Cubit<ReviewsState> {
  ReviewsCubit(
    this.addReviewUseCase,
    this.editReviewUseCase,
    this.deleteReviewUseCase,
  ) : super(ReviewsInitial());
  final AddReviewUseCase addReviewUseCase;
  final EditReviewUseCase editReviewUseCase;
  final DeleteReviewUseCase deleteReviewUseCase;

  addReview({
    required int doctorID,
    required num rating,
    required String comment,
  }) async {
    if (!isClosed) {
      emit(AddReviewLoading());
    }
    var response = await addReviewUseCase.addReviewUseCase(
      doctorID: doctorID,
      rating: rating,
      comment: comment,
    );

    response.fold(
      (failure) {
        if (!isClosed) {
          emit(AddReviewFailure(message: failure.message));
        }
      },
      (success) {
        if (!isClosed) {
          emit(AddReviewSuccess(review: success));
        }
      },
    );
  }

  editReview({
    required int doctorID,
    required num rating,
    required String comment,
  }) async {
    if (!isClosed) {
      emit(EditReviewLoading());
    }
    var response = await editReviewUseCase.editReviewUseCase(
      doctorID: doctorID,
      rating: rating,
      comment: comment,
    );

    response.fold(
      (failure) {
        if (!isClosed) {
          emit(EditReviewFailure(message: failure.message));
        }
      },
      (success) {
        if (!isClosed) {
          emit(EditReviewSuccess(review: success));
        }
      },
    );
  }

  deleteReview({
    required int doctorID,
    required num rating,
    required String comment,
    required int patientID,
  }) async {
    if (!isClosed) {
      emit(DeleteReviewLoading());
    }
    var response = await deleteReviewUseCase.deleteReviewUseCase(
      doctorID: doctorID,
      rating: rating,
      comment: comment,
      patientID: patientID,
    );

    response.fold(
      (failure) {
        if (!isClosed) {
          emit(DeleteReviewFailure(message: failure.message));
        }
      },
      (success) {
        if (!isClosed) {
          emit(const DeleteReviewSuccess());
        }
      },
    );
  }
}

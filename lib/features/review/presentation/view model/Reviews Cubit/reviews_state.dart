part of 'reviews_cubit.dart';

sealed class ReviewsState extends Equatable {
  const ReviewsState();

  @override
  List<Object> get props => [];
}

final class ReviewsInitial extends ReviewsState {}

final class AddReviewSuccess extends ReviewsState {
  final ReviewEntity review;

  const AddReviewSuccess({required this.review});
}

final class AddReviewLoading extends ReviewsState {}

final class AddReviewFailure extends ReviewsState {
  final String message;

  const AddReviewFailure({required this.message});
}

final class EditReviewSuccess extends ReviewsState {
  final ReviewEntity review;

  const EditReviewSuccess({required this.review});
}

final class EditReviewLoading extends ReviewsState {}

final class EditReviewFailure extends ReviewsState {
  final String message;

  const EditReviewFailure({required this.message});
}

final class DeleteReviewSuccess extends ReviewsState {
  const DeleteReviewSuccess();
}

final class DeleteReviewLoading extends ReviewsState {}

final class DeleteReviewFailure extends ReviewsState {
  final String message;

  const DeleteReviewFailure({required this.message});
}

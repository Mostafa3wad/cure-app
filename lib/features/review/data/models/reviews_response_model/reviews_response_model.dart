import 'package:equatable/equatable.dart';

import 'review_model.dart';

class ReviewsResponseModel extends Equatable {
  final bool? success;
  final String? message;
  final List<ReviewModel>? data;

  const ReviewsResponseModel({this.success, this.message, this.data});

  factory ReviewsResponseModel.fromJson(Map<String, dynamic> json) {
    return ReviewsResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => ReviewModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'success': success,
    'message': message,
    'data': data?.map((e) => e.toJson()).toList(),
  };

  @override
  List<Object?> get props => [success, message, data];
}

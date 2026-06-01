import 'package:equatable/equatable.dart';

import 'create_booking_model.dart';

class CreateBookingResponseModel extends Equatable {
  final bool? success;
  final String? message;
  final CreateBookingModel? data;

  const CreateBookingResponseModel({this.success, this.message, this.data});

  factory CreateBookingResponseModel.fromJson(Map<String, dynamic> json) {
    return CreateBookingResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : CreateBookingModel.fromJson(json['data'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() => {
    'success': success,
    'message': message,
    'data': data?.toJson(),
  };

  @override
  List<Object?> get props => [success, message, data];
}

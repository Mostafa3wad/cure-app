import 'package:equatable/equatable.dart';

import 'doctor_details_model.dart';

class DoctorDetailsResponseModel extends Equatable {
  final bool? success;
  final String? message;
  final DoctorDetailsModel? data;

  const DoctorDetailsResponseModel({this.success, this.message, this.data});

  factory DoctorDetailsResponseModel.fromJson(Map<String, dynamic> json) {
    return DoctorDetailsResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : DoctorDetailsModel.fromJson(json['data'] as Map<String, dynamic>),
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

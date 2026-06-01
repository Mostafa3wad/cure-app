import 'package:equatable/equatable.dart';

import 'doctor_model.dart';

class DoctorResponseModel extends Equatable {
  final bool? success;
  final String? message;
  final List<DoctorModel>? data;

  const DoctorResponseModel({this.success, this.message, this.data});

  factory DoctorResponseModel.fromJson(Map<String, dynamic> json) =>
      DoctorResponseModel(
        success: json['success'] as bool?,
        message: json['message'] as String?,
        data: (json['data'] as List<dynamic>?)
            ?.map((e) => DoctorModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
    'success': success,
    'message': message,
    'data': data?.map((e) => e.toJson()).toList(),
  };

  @override
  List<Object?> get props => [success, message, data];
}

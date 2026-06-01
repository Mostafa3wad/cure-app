import 'package:cure_app/features/Doctors/data/models/doctor_model/doctor_model.dart';
import 'package:equatable/equatable.dart';

class FavoriteResponseModel extends Equatable {
  final bool? success;
  final String? message;
  final List<DoctorModel>? data;

  const FavoriteResponseModel({this.success, this.message, this.data});

  factory FavoriteResponseModel.fromJson(Map<String, dynamic> json) {
    return FavoriteResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => DoctorModel.fromJson(e as Map<String, dynamic>))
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

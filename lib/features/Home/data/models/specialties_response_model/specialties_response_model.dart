import 'package:cure_app/features/Home/data/models/specialties_response_model/specialties_model.dart';
import 'package:equatable/equatable.dart';

class SpecialtiesResponseModel extends Equatable {
  final bool? success;
  final String? message;
  final List<SpecialtiesModel>? data;

  const SpecialtiesResponseModel({this.success, this.message, this.data});

  factory SpecialtiesResponseModel.fromJson(Map<String, dynamic> json) {
    return SpecialtiesResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => SpecialtiesModel.fromJson(e as Map<String, dynamic>))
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

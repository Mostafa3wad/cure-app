import 'package:equatable/equatable.dart';

import 'searched_doctor_model.dart';

class SearchResponseModel extends Equatable {
  final bool? success;
  final String? message;
  final SearchedDoctorsModel? data;

  const SearchResponseModel({this.success, this.message, this.data});

  factory SearchResponseModel.fromJson(Map<String, dynamic> json) {
    return SearchResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : SearchedDoctorsModel.fromJson(json['data'] as Map<String, dynamic>),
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

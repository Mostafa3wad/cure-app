import 'package:equatable/equatable.dart';

import 'history_model.dart';

class HistoryResponseModel extends Equatable {
  final bool? success;
  final String? message;
  final List<HistoryModel>? data;

  const HistoryResponseModel({this.success, this.message, this.data});

  factory HistoryResponseModel.fromJson(Map<String, dynamic> json) {
    return HistoryResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => HistoryModel.fromJson(e as Map<String, dynamic>))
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

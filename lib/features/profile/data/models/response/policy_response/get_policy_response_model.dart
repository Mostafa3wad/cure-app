import 'package:cure_app/features/profile/data/models/response/policy_response/policy_model.dart';

class GetPolicyResponseModel {
  List<PolicyModel>? data;

  GetPolicyResponseModel({this.data});

  factory GetPolicyResponseModel.fromJson(List<dynamic> json) {
    return GetPolicyResponseModel(
      data: (json).map((e) => PolicyModel.fromJson(e)).toList(),
    );
  }
}

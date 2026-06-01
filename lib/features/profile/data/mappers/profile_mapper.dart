import 'package:cure_app/core/models/user_model.dart';
import 'package:cure_app/features/profile/data/models/response/faqs_response/faq_question_model.dart';
import 'package:cure_app/features/profile/data/models/response/faqs_response/faqs_response_model.dart';
import 'package:cure_app/features/profile/data/models/response/policy_response/get_policy_response_model.dart';
import 'package:cure_app/features/profile/data/models/response/policy_response/policy_model.dart';
import 'package:cure_app/features/profile/data/models/response/update_profile_response_model.dart';
import 'package:cure_app/features/profile/domain/entities/faqs_entity.dart';
import 'package:cure_app/features/profile/domain/entities/policy_entity.dart';
import 'package:cure_app/features/profile/domain/entities/profile_entity.dart';

extension UserModelMapper on UserModel {
  ProfileEntity toEntity() => ProfileEntity(
    name: name,
    address: address,
    imgUrl: imgUrl,
    birthDate: birthDate,
    phoneNumber: phoneNumber,
    email: email,
    latitude: latitude,
    longitude: longitude,
  );
}

extension ProfileEntityMapper on ProfileEntity {
  UserModel toModel() => UserModel(
    name: name,
    address: address ?? '',
    imgUrl: imgUrl ?? '',
    birthDate: birthDate,
    phoneNumber: phoneNumber,
    email: email,
    latitude: latitude,
    longitude: longitude,
  );
}

extension ProfileResponseMapper on UpdateProfileResponseModel {
  ProfileEntity toEntity() => ProfileEntity(
    name: name,
    address: address,
    imgUrl: imgUrl,
    birthDate: birthDate,
    phoneNumber: phoneNumber,
    email: email,
  );
  UserModel toModel() => UserModel(
    name: name,
    address: address,
    imgUrl: imgUrl,
    birthDate: birthDate,
    phoneNumber: phoneNumber,
    email: email,
  );
}

extension FaqListMapper on FaqsResponseModel {
  List<FaqsEntity>? toEntity() => data?.map((e) => e.toEntity()).toList();
}

extension FaqMapper on FaqQuestionModel {
  FaqsEntity toEntity() =>
      FaqsEntity(question: question, answer: answer, id: id);
}

extension PolicyListMapper on GetPolicyResponseModel {
  List<PolicyEntity>? toEntity() => data?.map((e) => e.toEntity()).toList();
}

extension PolicyMapper on PolicyModel {
  PolicyEntity toEntity() =>
      PolicyEntity(title: title, content: content, id: id);
}

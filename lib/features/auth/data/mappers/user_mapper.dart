import 'package:cure_app/core/models/user_model.dart';
import 'package:cure_app/features/auth/data/models/response/get_profile_response_model.dart';
import 'package:cure_app/features/auth/domain/entities/user_entity.dart';

extension UserMapper on GetProfileResponseModel {
  UserEntity toEntity() => UserEntity(
    name: name,
    email: email,
    phoneNumber: phoneNumber,
    address: address,
    birthDate: birthDate,
    imgUrl: imgUrl,
  );
  UserModel toModel() => UserModel(
    name: name,
    email: email,
    phoneNumber: phoneNumber,
    address: address,
    birthDate: birthDate,
    imgUrl: imgUrl,
  );
}

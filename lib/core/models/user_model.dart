import 'package:hive_flutter/hive_flutter.dart';

part 'user_model.g.dart';

@HiveType(typeId: 1)
class UserModel {
  @HiveField(0)
  final String name;
  @HiveField(1)
  final String email;
  @HiveField(2)
  final String phoneNumber;
  @HiveField(3)
  final String imgUrl;
  @HiveField(4)
  final String address;
  @HiveField(5)
  final double? latitude;
  @HiveField(6)
  final double? longitude;
  @HiveField(7)
  final DateTime birthDate;

  UserModel({
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.imgUrl,
    required this.address,
    this.latitude,
    this.longitude,
    required this.birthDate,
  });

  UserModel copyWith({
    String? name,
    String? email,
    String? phoneNumber,
    String? imgUrl,
    String? address,
    double? latitude,
    double? longitude,
    DateTime? birthDate,
  }) {
    return UserModel(
      name: name ?? this.name,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      imgUrl: imgUrl ?? this.imgUrl,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      birthDate: birthDate ?? this.birthDate,
    );
  }
}

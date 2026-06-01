import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';

class UpdateProfileRequestModel {
  String name;
  String email;
  String phoneNumber;
  String birthDate;
  String? address;
  String? imgPath;
  MultipartFile? imgFile;
  double? latitude;
  double? longitude;

  UpdateProfileRequestModel({
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.birthDate,
    this.address,
    this.latitude,
    this.longitude,
    this.imgPath,
  });
  static String _cleanUpdated(String value) {
    return value.replaceAll(RegExp(r' \(Updated\)'), '');
  }

  Future<Map<String, dynamic>> toJson() async {
    String? base64Image;
    if (imgPath != null && imgPath!.isNotEmpty) {
      final bytes = await File(imgPath!).readAsBytes();
      base64Image = base64Encode(bytes);
    }

    final map = <String, dynamic>{};
    map['FullName'] = _cleanUpdated(name);
    map['Email'] = _cleanUpdated(email);
    map['PhoneNumber'] = _cleanUpdated(phoneNumber);
    map['BirthDate'] = birthDate;

    if (address != null) map['Address'] = _cleanUpdated(address!);
    if (base64Image != null) map['ImgFile'] = base64Image;
    if (latitude != null) map['Latitude'] = latitude.toString();
    if (longitude != null) map['Longitude'] = longitude.toString();

    return map;
  }

  Future<FormData> toFormData() async {
    final formData = FormData.fromMap({
      'FullName': _cleanUpdated(name),
      'Email': _cleanUpdated(email),
      'PhoneNumber': _cleanUpdated(phoneNumber),
      'BirthDate': birthDate,
      if (address != null) 'Address': _cleanUpdated(address!),
      if (latitude != null) 'Latitude': latitude,
      if (longitude != null) 'Longitude': longitude,
      if (imgPath != null && imgPath!.isNotEmpty)
        'ImgFile': await MultipartFile.fromFile(
          imgPath!,
          filename: imgPath!.split('/').last,
        ),
    });

    return formData;
  }
}

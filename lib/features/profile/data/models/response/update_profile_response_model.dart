class UpdateProfileResponseModel {
  final String name;

  final String email;

  final String phoneNumber;

  final String address;

  final DateTime birthDate;

  final String imgUrl;

  UpdateProfileResponseModel({
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.address,
    required this.birthDate,
    required this.imgUrl,
  });

  static String _cleanUpdated(String value) {
    return value.replaceAll(RegExp(r' \(Updated\)'), '').trim();
  }

  factory UpdateProfileResponseModel.fromJson(Map<String, dynamic> json) =>
      UpdateProfileResponseModel(
        name: _cleanUpdated(json['fullName'] as String),
        email: _cleanUpdated(json['email'] as String),
        phoneNumber: _cleanUpdated(json['phoneNumber'] as String),
        address: _cleanUpdated(json['address'] as String),
        birthDate: DateTime.parse(json['birthDate'] as String),
        imgUrl: _cleanUpdated(json['imgUrl'] as String),
      );

  Map<String, dynamic> toJson() => {
    'fullName': name,
    'email': email,
    'phoneNumber': phoneNumber,
    'address': address,
    'birthDate': birthDate,
    'imgUrl': imgUrl,
  };
}

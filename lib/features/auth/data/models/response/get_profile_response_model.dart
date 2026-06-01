class GetProfileResponseModel {
  final String name;

  final String email;

  final String phoneNumber;

  final String address;

  final DateTime birthDate;

  final String imgUrl;

  GetProfileResponseModel({
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.address,
    required this.birthDate,
    required this.imgUrl,
  });

  factory GetProfileResponseModel.fromJson(Map<String, dynamic> json) =>
      GetProfileResponseModel(
        name: json['fullName'] as String,
        email: json['email'] as String,
        phoneNumber: json['phoneNumber'] as String,
        address: json['address'] as String,
        birthDate: DateTime.parse(json['birthDate'] as String),
        imgUrl: json['imgUrl'] as String,
      );

  Map<String, dynamic> toJson() => {
    'fullName': name,
    'email': email,
    'phoneNumber': phoneNumber,
    'address': address,
    'birthDate': birthDate,
    'imgUrl': imgUrl,
  };

  GetProfileResponseModel copyWith({
    String? name,
    String? email,
    String? phoneNumber,
    String? address,
    DateTime? birthDate,
    String? imgUrl,
  }) {
    return GetProfileResponseModel(
      name: name ?? this.name,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      address: address ?? this.address,
      birthDate: birthDate ?? this.birthDate,
      imgUrl: imgUrl ?? this.imgUrl,
    );
  }
}

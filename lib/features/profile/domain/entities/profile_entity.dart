class ProfileEntity {
  String name;
  String email;
  String? address;
  String phoneNumber;
  DateTime birthDate;
  String? imgUrl;
  double? latitude;
  double? longitude;

  ProfileEntity({
    required this.name,
    this.address,
    required this.email,
    this.imgUrl,
    required this.phoneNumber,
    required this.birthDate,
    this.latitude,
    this.longitude,
  });
}

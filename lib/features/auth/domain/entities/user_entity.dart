class UserEntity {
  final String name;
  final String email;
  final String phoneNumber;
  final String address;
  final DateTime birthDate;
  final String imgUrl;

  const UserEntity({
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.address,
    required this.birthDate,
    required this.imgUrl,
  });
}

import 'package:cure_app/features/Doctors/domain/entities/doctor_enitiy.dart';

class DoctorModel extends DoctorEntity {
  const DoctorModel({
    required super.id,
    required super.fullName,
    required super.about,
    required super.imgUrl,
    required super.specialityId,
    required super.specialistTitle,
    required super.address,
    required super.rating,
    required super.distance,
    required super.isFavourite,
    required super.price,
    required super.startDate,
    required super.endDate,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) => DoctorModel(
    id: json['id'] as int?,
    fullName: json['fullName'] as String?,
    about: json['about'] as String?,
    imgUrl: json['imgUrl'] as String?,
    specialityId: json['specialityId'] as int?,
    specialistTitle: json['specialistTitle'] as String?,
    address: json['address'] as String?,
    rating: (json['rating'] as num?)?.toDouble(),
    distance: json['distance'],
    isFavourite: json['isFavourite'] as bool?,
    price: json['price'] as int?,
    startDate: json['startDate'],
    endDate: json['endDate'],
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'fullName': fullName,
    'about': about,
    'imgUrl': imgUrl,
    'specialityId': specialityId,
    'specialistTitle': specialistTitle,
    'address': address,
    'rating': rating,
    'distance': distance,
    'isFavourite': isFavourite,
    'price': price,
    'startDate': startDate,
    'endDate': endDate,
  };

  DoctorEntity toEntity() => DoctorEntity(
    id: id,
    fullName: fullName,
    about: about,
    imgUrl: imgUrl,
    specialityId: specialityId,
    specialistTitle: specialistTitle,
    address: address,
    rating: rating,
    distance: distance,
    isFavourite: isFavourite,
    price: price,
    startDate: startDate,
    endDate: endDate,
  );
}

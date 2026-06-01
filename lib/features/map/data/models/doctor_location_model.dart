import 'package:cure_app/features/map/domain/entities/doctor_location_entity.dart';
import 'package:flutter/foundation.dart';

@immutable
class DoctorLocationModel extends DoctorLocationEntity {
  const DoctorLocationModel({
    required super.id,
    required super.fullName,
    required super.about,
    required super.latitude,
    required super.longitude,
    required super.imgUrl,
    required super.specialityId,
    required super.specialistTitle,
    required super.address,
    required super.rating,
    required super.isFavourite,
    required super.price,
    super.distance,
    super.startDate,
    super.endDate,
  });
  factory DoctorLocationModel.fromJson(Map<String, dynamic> json) {
    return DoctorLocationModel(
      id: json['id'],
      fullName: json['fullName'],
      about: json['about'],
      imgUrl: json['imgUrl'],
      specialityId: json['specialityId'],
      address: json['address'],
      isFavourite: json['isFavourite'] ?? false,
      specialistTitle: json['specialistTitle'],
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      price: (json['price'] as num?)?.toInt() ?? 0,
      distance: (json['distance'] as num?)?.toDouble(),
      startDate: json['startDate'] != null
          ? DateTime.tryParse(json['startDate'])
          : null,
      endDate: json['endDate'] != null
          ? DateTime.tryParse(json['endDate'])
          : null,
      latitude: json['latitude'],
      longitude: json['longitude'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fullName': fullName,
      'about': about,
      'latitude': latitude,
      'longitude': longitude,
      'imgUrl': imgUrl,
      'specialityId': specialityId,
      'specialistTitle': specialistTitle,
      'address': address,
      'rating': rating,
      'isFavourite': isFavourite,
      'price': price,
      'distance': distance,
      'startDate': startDate?.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [
    id,
    fullName,
    about,
    imgUrl,
    specialityId,
    specialistTitle,
    address,
    rating,
    distance,
    isFavourite,
    price,
    startDate,
    endDate,
    latitude,
    longitude,
  ];
}

import 'package:equatable/equatable.dart';

class DoctorLocationEntity extends Equatable {
  final int id;
  final String fullName;
  final String? about;
  final String? imgUrl;
  final int specialityId;
  final String specialistTitle;
  final String address;
  final double rating;
  final double? distance;
  final bool? isFavourite;
  final int price;
  final DateTime? startDate;
  final DateTime? endDate;
  final double latitude;
  final double longitude;

  @override
  const DoctorLocationEntity({
    required this.id,
    required this.fullName,
    required this.specialityId,
    required this.price,
    required this.specialistTitle,
    required this.address,
    required this.rating,
    required this.latitude,
    required this.longitude,
    this.about,
    this.imgUrl,
    this.distance,
    this.isFavourite,
    this.startDate,
    this.endDate,
  });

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

enum DoctorSortTyps { mostRecommended, priceLow, priceHigh }

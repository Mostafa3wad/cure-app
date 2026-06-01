import 'package:equatable/equatable.dart';

class DoctorEntity extends Equatable {
  final int? id;
  final String? fullName;
  final String? about;
  final String? imgUrl;
  final int? specialityId;
  final String? specialistTitle;
  final String? address;
  final double? rating;
  final dynamic distance;
  final bool? isFavourite;
  final int? price;
  final dynamic startDate;
  final dynamic endDate;

  const DoctorEntity({
    required this.id,
    required this.fullName,
    required this.about,
    required this.imgUrl,
    required this.specialityId,
    required this.specialistTitle,
    required this.address,
    required this.rating,
    required this.distance,
    required this.isFavourite,
    required this.price,
    required this.startDate,
    required this.endDate,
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
  ];
}

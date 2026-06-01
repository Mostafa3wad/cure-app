import 'package:cure_app/features/Doctors/domain/entities/available_slot_entity.dart';
import 'package:equatable/equatable.dart';
import 'review_entity.dart';

class DoctorDetailsEntity extends Equatable {
  final int? id;
  final String? userId ;
  final String? fullName;
  final String? email;
  final String? phoneNumber;
  final String? address;
  final String? about;
  final num? rating;
  final int? pricePerHour;
  final int? experienceYears;
  final String? imgUrl;
  final int? reviewsCount;
  final List<String>? specialities;
  final List<dynamic>? licenses;
  final num? latitude;
  final num? langtude;
  final int? bookingCount;
  final List<AvailableSlotEntity>? availableSlots;
  final List<ReviewEntity>? reviews;

  const DoctorDetailsEntity({
    required this.id,
    required this.userId,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.address,
    required this.about,
    required this.rating,
    required this.pricePerHour,
    required this.experienceYears,
    required this.imgUrl,
    required this.reviewsCount,
    required this.specialities,
    required this.licenses,
    required this.latitude,
    required this.langtude,
    required this.bookingCount,
    required this.availableSlots,
    required this.reviews,
  });

  @override
  List<Object?> get props => [
    id,
    fullName,
    email,
    phoneNumber,
    address,
    about,
    rating,
    pricePerHour,
    experienceYears,
    imgUrl,
    reviewsCount,
    specialities,
    licenses,
    latitude,
    langtude,
    bookingCount,
    availableSlots,
    reviews,
  ];
}

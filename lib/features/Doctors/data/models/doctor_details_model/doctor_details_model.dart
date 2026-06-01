import 'package:cure_app/features/Doctors/data/models/doctor_details_model/available_slot_model.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_details_entity.dart';
import 'review_model.dart';

class DoctorDetailsModel extends DoctorDetailsEntity {
  final List<ReviewModel>? modelReviews;

  DoctorDetailsModel({
    super.id,
    super.userId,
    super.fullName,
    super.email,
    super.phoneNumber,
    super.address,
    super.about,
    super.rating,
    super.pricePerHour,
    super.experienceYears,
    super.imgUrl,
    super.reviewsCount,
    super.specialities,
    super.licenses,
    super.latitude,
    super.langtude,
    super.bookingCount,
    super.availableSlots,
    List<ReviewModel>? reviews,
  }) : modelReviews = reviews,
       super(reviews: reviews?.map((r) => r.toEntity()).toList());

  factory DoctorDetailsModel.fromJson(Map<String, dynamic> json) =>
      DoctorDetailsModel(
        id: json['id'] as int?,
        userId: json['userId'] as String?,
        fullName: json['fullName'] as String?,
        email: json['email'] as String?,
        phoneNumber: json['phoneNumber'] as String?,
        address: json['address'] as String?,
        about: json['about'] as String?,
        rating: json['rating'] as num?,
        pricePerHour: json['pricePerHour'] as int?,
        experienceYears: json['experienceYears'] as int?,
        imgUrl: json['imgUrl'] as String?,
        reviewsCount: json['reviewsCount'] as int?,
        specialities: (json['specialities'] as List<dynamic>?)
            ?.map((e) => e.toString())
            .toList(),

        licenses: json['licenses'] as List<dynamic>?,
        latitude: json['latitude'] as num?,
        langtude: json['langtude'] as num?,
        bookingCount: json['bookingCount'] as int?,
        availableSlots: (json['availableSlots'] as List<dynamic>?)
            ?.map((e) => AvailableSlotModel.fromJson(e as Map<String, dynamic>))
            .toList(),
        reviews: (json['reviews'] as List<dynamic>?)
            ?.map((e) => ReviewModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
    'id': id,
    'fullName': fullName,
    'email': email,
    'phoneNumber': phoneNumber,
    'address': address,
    'about': about,
    'rating': rating,
    'pricePerHour': pricePerHour,
    'experienceYears': experienceYears,
    'imgUrl': imgUrl,
    'reviewsCount': reviewsCount,
    'specialities': specialities,
    'licenses': licenses,
    'latitude': latitude,
    'langtude': langtude,
    'bookingCount': bookingCount,
    'availableSlots': availableSlots,
    'reviews': modelReviews?.map((e) => e.toJson()).toList(),
  };

  DoctorDetailsEntity toEntity() => DoctorDetailsEntity(
    id: id,
    fullName: fullName,
    userId: userId,
    email: email,
    phoneNumber: phoneNumber,
    address: address,
    about: about,
    rating: rating,
    pricePerHour: pricePerHour,
    experienceYears: experienceYears,
    imgUrl: imgUrl,
    reviewsCount: reviewsCount,
    specialities: specialities,
    licenses: licenses,
    latitude: latitude,
    langtude: langtude,
    bookingCount: bookingCount,
    availableSlots: availableSlots,
    reviews: modelReviews?.map((r) => r.toEntity()).toList(),
  );
}

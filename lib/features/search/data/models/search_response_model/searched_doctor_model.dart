import 'package:cure_app/features/Doctors/data/models/doctor_model/doctor_model.dart';
import 'package:cure_app/features/search/domain/entities/searched_doctors_entity.dart.dart';

class SearchedDoctorsModel extends SearchedDoctorsEntity {
  const SearchedDoctorsModel({
    super.currentPage,
    super.totalPages,
    super.totalDoctors,
    super.pageSize,
    super.doctors,
  });

  factory SearchedDoctorsModel.fromJson(Map<String, dynamic> json) =>
      SearchedDoctorsModel(
        currentPage: json['currentPage'] as int?,
        totalPages: json['totalPages'] as int?,
        totalDoctors: json['totalDoctors'] as int?,
        pageSize: json['pageSize'] as int?,
        doctors: (json['doctors'] as List?)
            ?.map((e) => DoctorModel.fromJson(e))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
    'currentPage': currentPage,
    'totalPages': totalPages,
    'totalDoctors': totalDoctors,
    'pageSize': pageSize,
    'doctors': doctors,
  };

  SearchedDoctorsEntity toEntity() {
    return SearchedDoctorsEntity(
      currentPage: currentPage,
      totalPages: totalPages,
      totalDoctors: totalDoctors,
      pageSize: pageSize,
      doctors: doctors
          ?.map((doctor) => (doctor as DoctorModel).toEntity())
          .toList(),
    );
  }
}

import 'package:cure_app/features/Doctors/domain/entities/doctor_enitiy.dart';
import 'package:equatable/equatable.dart';

class SearchedDoctorsEntity extends Equatable {
  final int? currentPage;
  final int? totalPages;
  final int? totalDoctors;
  final int? pageSize;
  final List<DoctorEntity>? doctors;

  const SearchedDoctorsEntity({
    this.currentPage,
    this.totalPages,
    this.totalDoctors,
    this.pageSize,
    this.doctors,
  });

  @override
  List<Object?> get props => [
    currentPage,
    totalPages,
    totalDoctors,
    pageSize,
    doctors,
  ];
}

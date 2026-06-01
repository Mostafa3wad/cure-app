part of 'doctors_cubit.dart';

sealed class DoctorsState extends Equatable {
  const DoctorsState();

  @override
  List<Object> get props => [];
}

final class DoctorsInitial extends DoctorsState {}

final class GetAllDoctorsSuccess extends DoctorsState {
  final List<DoctorEntity> doctors;

  const GetAllDoctorsSuccess({required this.doctors});
}

final class GetAllDoctorsLoading extends DoctorsState {}

final class GetAllDoctorsFailure extends DoctorsState {
  final String message;

  const GetAllDoctorsFailure({required this.message});
}

final class GetNearestDoctorsSuccess extends DoctorsState {
  final List<DoctorEntity> doctors;

  const GetNearestDoctorsSuccess({required this.doctors});
  @override
  List<Object> get props => [doctors];
}

final class GetNearestDoctorsFailure extends DoctorsState {
  final String message;

  const GetNearestDoctorsFailure({required this.message});
}

final class GetNearestDoctorsLoading extends DoctorsState {}

final class GetAllDoctorsInSpecialistSuccess extends DoctorsState {
  final List<DoctorEntity> doctors;

  const GetAllDoctorsInSpecialistSuccess({required this.doctors});
}

final class GetAllDoctorsInSpecialistFailure extends DoctorsState {
  final String message;

  const GetAllDoctorsInSpecialistFailure({required this.message});
}

final class GetAllDoctorsInSpecialistLoading extends DoctorsState {}

final class GetDoctorDetailsSuccess extends DoctorsState {
  final DoctorDetailsEntity doctor;

  const GetDoctorDetailsSuccess({required this.doctor});
}

final class GetDoctorDetailsFailure extends DoctorsState {
  final String message;

  const GetDoctorDetailsFailure({required this.message});
}

final class GetDoctorDetailsLoading extends DoctorsState {}

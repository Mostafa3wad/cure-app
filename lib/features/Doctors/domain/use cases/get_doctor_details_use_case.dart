import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_details_entity.dart';
import 'package:cure_app/features/Doctors/domain/repositories/doctors_repository.dart';
import 'package:dartz/dartz.dart';

class GetDoctorDetailsUseCase {
  final DoctorsRepository repo;

  GetDoctorDetailsUseCase({required this.repo});

  Future<Either<Failure, DoctorDetailsEntity>> getDoctorDetails({
    required int doctorID,
  }) async {
    return await repo.getDoctorDeatils(doctorID: doctorID);
  }
}

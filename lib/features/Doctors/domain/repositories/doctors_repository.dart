import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_details_entity.dart';
import 'package:dartz/dartz.dart';

import '../entities/doctor_enitiy.dart';

/// Authentication repository contract
abstract class DoctorsRepository {
  Future<Either<Failure, List<DoctorEntity>>> getAllDoctors();

  Future<Either<Failure, List<DoctorEntity>>> getAllDoctorsInSpecialist({
    required int specialistID,
  });

  Future<Either<Failure, List<DoctorEntity>>> getNearestDoctors();

  Future<Either<Failure, DoctorDetailsEntity>> getDoctorDeatils({
    required int doctorID,
  });
}

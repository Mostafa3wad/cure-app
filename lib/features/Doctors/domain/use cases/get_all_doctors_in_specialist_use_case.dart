import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_enitiy.dart';
import 'package:cure_app/features/Doctors/domain/repositories/doctors_repository.dart';
import 'package:dartz/dartz.dart';

class GetAllDoctorsInSpecialistUseCase {
  final DoctorsRepository repo;

  GetAllDoctorsInSpecialistUseCase({required this.repo});

  Future<Either<Failure, List<DoctorEntity>?>>
  getAllDoctorsInSpecialistUseCase({required int specialistID}) async {
    return await repo.getAllDoctorsInSpecialist(specialistID: specialistID);
  }
}

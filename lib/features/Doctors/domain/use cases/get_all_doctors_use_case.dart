import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_enitiy.dart';
import 'package:cure_app/features/Doctors/domain/repositories/doctors_repository.dart';
import 'package:dartz/dartz.dart';

class GetAllDoctorsUseCase {
  final DoctorsRepository repo;

  GetAllDoctorsUseCase({required this.repo});

  Future<Either<Failure, List<DoctorEntity>?>> getAllDoctorsUseCase() async {
    return await repo.getAllDoctors();
  }
}

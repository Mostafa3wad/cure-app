import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_enitiy.dart';
import 'package:cure_app/features/Doctors/domain/repositories/doctors_repository.dart';
import 'package:dartz/dartz.dart';

class GetNearestDoctorsUseCase {
  final DoctorsRepository repo;

  GetNearestDoctorsUseCase({required this.repo});

  Future<Either<Failure, List<DoctorEntity>?>>
  getNearestDoctorsUseCase() async {
    return await repo.getNearestDoctors();
  }
}

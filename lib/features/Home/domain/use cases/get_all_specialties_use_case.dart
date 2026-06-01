import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/Home/domain/entities/specialty_entity.dart';
import 'package:cure_app/features/Home/domain/repositories/home_repository.dart';
import 'package:dartz/dartz.dart';

class GetAllSpecialtiesUseCase {
  final HomeRepository repo;

  GetAllSpecialtiesUseCase({required this.repo});

  Future<Either<Failure, List<SpecialtyEntity>?>>
  getAllSpecialtiesUseCase() async {
    return await repo.getAllSpecialties();
  }
}

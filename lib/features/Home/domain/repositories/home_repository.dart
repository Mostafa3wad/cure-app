import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/Home/domain/entities/specialty_entity.dart';
import 'package:dartz/dartz.dart';

abstract class HomeRepository {
  Future<Either<Failure, List<SpecialtyEntity>?>> getAllSpecialties();
}

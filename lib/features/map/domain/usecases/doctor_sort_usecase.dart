import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/doctor_location_entity.dart';
import '../repositories/map_repository.dart' show MapRepository;

class DoctorSortUsecase {
  final MapRepository repository;

  DoctorSortUsecase(this.repository);

  Future<Either<Failure, List<DoctorLocationEntity>>> call(
    DoctorSortTyps type,
  ) async => await repository.doctorsSort(type);
}

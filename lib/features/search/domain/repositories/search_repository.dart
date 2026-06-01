import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_enitiy.dart';
import 'package:cure_app/features/search/domain/entities/history_entity.dart';
import 'package:dartz/dartz.dart';

/// Authentication repository contract
abstract class SearchRepository {
  Future<Either<Failure, List<DoctorEntity>>> getSearchedDoctors({
    required String query,
    required int pageNumber,
    int? pageSize = 10,
    int? specialityId,
    String? gender,
    String? sortBy,
  });

  Future<Either<Failure, List<HistoryEntity>>> getHistory();
}

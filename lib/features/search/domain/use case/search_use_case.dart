import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_enitiy.dart';
import 'package:cure_app/features/search/domain/repositories/search_repository.dart';
import 'package:dartz/dartz.dart';

class SearchUseCase {
  final SearchRepository searchRepository;

  SearchUseCase({required this.searchRepository});
  Future<Either<Failure, List<DoctorEntity>>> searchUseCase({
    required String query,
    required int pageNumber,
    int? pageSize = 10,
    int? specialityId,
    String? gender,
    String? sortBy,
  }) async {
    return await searchRepository.getSearchedDoctors(
      query: query,
      pageNumber: pageNumber,
      pageSize: pageSize,
      specialityId: specialityId,
      sortBy: sortBy,
      gender: gender,
    );
  }
}

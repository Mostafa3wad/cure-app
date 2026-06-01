import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/core/network/dio_service.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_enitiy.dart';
import 'package:cure_app/features/search/data/models/history_response_model/history_response_model.dart';
import 'package:cure_app/features/search/data/models/search_response_model/search_response_model.dart';
import 'package:cure_app/features/search/domain/entities/history_entity.dart';
import 'package:cure_app/features/search/domain/repositories/search_repository.dart';
import 'package:dartz/dartz.dart';

class SearchRepoImpl implements SearchRepository {
  final DioService dioService;

  SearchRepoImpl({required this.dioService});

  @override
  Future<Either<Failure, List<DoctorEntity>>> getSearchedDoctors({
    required String query,
    required int pageNumber,
    int? pageSize = 10,
    int? specialityId,
    String? gender,
    String? sortBy,
  }) async {
    try {
      var response = await dioService.post(
        "api/Customer/SearchData/SearchDoctors",
        data: {
          "keyword": query,
          "specialityId": specialityId,
          "pageNumber": pageNumber,
          "pageSize": pageSize,
        },
      );
      var data = SearchResponseModel.fromJson(response.data);

      if (data.success!) {
        List<DoctorEntity> doctors = data.data!.doctors!;
        return Right(doctors);
      } else {
        return Left(ServerFailure(message: data.message!));
      }
    } on Exception catch (e) {
      if (e.toString().contains("SocketException")) {
        return const Left(NetworkFailure(message: "Check Internet Connection"));
      } else if (e.toString().contains("401")) {
        return const Left(ServerFailure(message: "User Not Unauthorized"));
      } else if (e.toString().contains("404")) {
        return const Left(ServerFailure(message: "Not Found"));
      } else {
        return Left(ServerFailure(message: e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<HistoryEntity>>> getHistory() async {
    try {
      var response = await dioService.get("api/Customer/SearchData/GetHistory");
      var data = HistoryResponseModel.fromJson(response.data);

      if (data.success!) {
        List<HistoryEntity> history = data.data!;
        return Right(history);
      } else {
        return Left(ServerFailure(message: data.message!));
      }
    } on Exception catch (e) {
      if (e.toString().contains("SocketException")) {
        return const Left(NetworkFailure(message: "Check Internet Connection"));
      } else if (e.toString().contains("401")) {
        return const Left(ServerFailure(message: "User Not Unauthorized"));
      } else if (e.toString().contains("404")) {
        return const Left(ServerFailure(message: "Not Found"));
      } else {
        return Left(ServerFailure(message: e.toString()));
      }
    }
  }
}

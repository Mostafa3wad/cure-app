import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/core/network/dio_service.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_enitiy.dart';
import 'package:cure_app/features/Favorite/data/models/favorite_response_model/favorite_response_model.dart';
import 'package:cure_app/features/Favorite/domain/repositories/favorite_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class FavoriteRepoImpl implements FavoriteRepo {
  final DioService dioService;

  FavoriteRepoImpl({required this.dioService});
  @override
  Future<Either<Failure, List<DoctorEntity>>> getFavoriteDoctors() async {
    try {
      final response = await dioService.get(
        "api/Customer/Favourites/GetAllFavourites",
      );

      // ✅ Handle body safely even if status code != 200
      final data = FavoriteResponseModel.fromJson(response.data);

      // Check if API returned success = true
      if (data.message == "No favourites found.") {
        return const Right([]);
      }
      if (data.success == true && data.data != null) {
        final entities = data.data!.map((e) => e.toEntity()).toList();
        return Right(entities);
      } else {
        // ✅ Server returned success=false (e.g. "no doctors found")
        return Left(ServerFailure(message: data.message ?? "No data found"));
      }
    } on DioException catch (e) {
      // ✅ Dio-specific errors
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.connectionError) {
        return const Left(NetworkFailure(message: "Check Internet Connection"));
      }

      // Try reading message from response if available
      final serverMessage = e.response?.data?['message']?.toString();

      return Left(
        ServerFailure(
          message:
              serverMessage ??
              "Something went wrong (${e.response?.statusCode ?? ''})",
        ),
      );
    } catch (e) {
      // ✅ Any other unexpected exception
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> favouriteAndUnFavourite({
    required int doctorID,
  }) async {
    try {
      final response = await dioService.post(
        "api/Customer/Favourites/FavouriteAndUnFavourite",
        data: {"doctorId": doctorID},
      );

      // ✅ Handle body safely even if status code != 200
      final data = FavoriteResponseModel.fromJson(response.data);

      // Check if API returned success = true
      if (data.message == "Doctor Added To Favourites Successfully.") {
        return const Right("Added");
      } else if (data.message ==
          "Doctor Removed From Favourites Successfully") {
        return const Right("Removed");
      } else {
        // ✅ Server returned success=false (e.g. "no doctors found")
        return Left(ServerFailure(message: data.message ?? "No data found"));
      }
    } on DioException catch (e) {
      // ✅ Dio-specific errors
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.connectionError) {
        return const Left(NetworkFailure(message: "Check Internet Connection"));
      }

      // Try reading message from response if available
      final serverMessage = e.response?.data?['message']?.toString();

      return Left(
        ServerFailure(
          message:
              serverMessage ??
              "Something went wrong (${e.response?.statusCode ?? ''})",
        ),
      );
    } catch (e) {
      // ✅ Any other unexpected exception
      return Left(ServerFailure(message: e.toString()));
    }
  }
}

import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/core/logging/app_logger.dart';
import 'package:cure_app/core/network/dio_service.dart';
import 'package:cure_app/features/Doctors/data/models/doctor_details_model/review_model.dart';
import 'package:cure_app/features/Doctors/domain/entities/review_entity.dart';
import 'package:cure_app/features/review/data/models/reviews_response_model/reviews_response_model.dart';
import 'package:cure_app/features/review/domain/repositories/reviews_repository.dart';
import 'package:dartz/dartz.dart';

class ReviewRepoImpl implements ReviewsRepository {
  final DioService dioService;

  ReviewRepoImpl({required this.dioService});
  @override
  Future<Either<Failure, ReviewEntity>> addReview({
    required int doctorID,
    required num rating,
    required String comment,
  }) async {
    try {
      var response = await dioService.post(
        "api/Customer/Reviews/AddReview",
        data: {
          "rating": rating.toInt(),
          "comment": comment,
          "doctorId": doctorID,
        },
      );

      AppLogger().info(response.data.toString());
      if ((response.data as Map).containsKey("success") &&
          response.data["success"]) {
        List reviewList = [];

        reviewList.add(response.data["data"]);

        var success = response.data["success"];
        var message = response.data["message"];
        var review = ReviewModel.fromJson(response.data["data"]);
        response.data = reviewList;
        if (success) {
          return Right(review);
        } else {
          return Left(ServerFailure(message: message));
        }
      } else {
        return Left(ServerFailure(message: response.data["message"]));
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
  Future<Either<Failure, String>> deleteReview({
    required int doctorID,
    required num rating,
    required String comment,
    required int patientID,
  }) async {
    try {
      var response = await dioService.delete(
        "api/Customer/Reviews/DeleteReview/$doctorID",
        data: {
          "doctorId": doctorID,
          "patientId": patientID,
          "rating": rating,
          "comment": comment,
        },
      );

      AppLogger().info(response.data.toString());
      if (response.data["success"]) {
        return Right(response.data["message"]);
      } else {
        return Left(ServerFailure(message: response.data["message"]));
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
  Future<Either<Failure, ReviewEntity>> editReview({
    required int doctorID,
    required num rating,
    required String comment,
  }) async {
    try {
      var response = await dioService.put(
        "api/Customer/Reviews/UpdateReview/$doctorID",
        data: {"doctorId": doctorID, "rating": rating, "comment": comment},
      );

      AppLogger().info(response.data.toString());
      List reviewList = [];

      reviewList.add(response.data["data"]);

      response.data = reviewList;

      var data = ReviewsResponseModel.fromJson(response.data);

      if (data.success!) {
        List<ReviewEntity> entities =
            (data.data?.map((e) => e.toEntity()).toList() ?? []);
        return Right(entities[0]);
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

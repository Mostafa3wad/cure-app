import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/core/network/dio_service.dart';
import 'package:cure_app/features/Doctors/data/models/doctor_details_model/doctor_details_response_model.dart';
import 'package:cure_app/features/Doctors/data/models/doctor_model/doctor_response_model.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_details_entity.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_enitiy.dart';
import 'package:cure_app/features/Doctors/domain/repositories/doctors_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class DoctorsRepoImpl implements DoctorsRepository {
  final DioService dioService;

  DoctorsRepoImpl({required this.dioService});

  @override
  Future<Either<Failure, List<DoctorEntity>>> getAllDoctors() async {
    try {
      var response = await dioService.get("api/Customer/Doctors/GetAllDoctors");
      var data = DoctorResponseModel.fromJson(response.data);

      if (data.success!) {
        List<DoctorEntity> entities =
            (data.data?.map((e) => e.toEntity()).toList() ?? []);
        return Right(entities);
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

  // @override
  // Future<Either<Failure, List<DoctorEntity>>> getAllDoctorsInSpecialist({
  //   required int specialistID,
  // }) async {
  //   try {
  //     var response = await dioService.get(
  //       "api/Customer/Specialists/GetAllDoctorsInSpecialist/$specialistID",
  //     );
  //     var data = DoctorResponseModel.fromJson(response.data);

  //     if (data.success!) {
  //       List<DoctorEntity> entities =
  //           (data.data?.map((e) => e.toEntity()).toList() ?? []);
  //       return Right(entities);
  //     } else {
  //       return Left(ServerFailure(message:data.message!));
  //     }
  //   } on Exception catch (e) {
  //     if (e.toString().contains("SocketException")) {
  //       return const Left(NetworkFailure(message:"Check Internet Connection"));
  //     } else if (e.toString().contains("401")) {
  //       return const Left(ServerFailure(message:"User Not Unauthorized"));
  //     } else if (e.toString().contains("404")) {
  //       return Left(ServerFailure(message:e.toString()));
  //     } else {
  //       return Left(ServerFailure(message:e.toString()));
  //     }
  //   }
  // }

  @override
  Future<Either<Failure, List<DoctorEntity>>> getAllDoctorsInSpecialist({
    required int specialistID,
  }) async {
    try {
      final response = await dioService.get(
        "api/Customer/Specialists/GetAllDoctorsInSpecialist/$specialistID",
      );

      // ✅ Handle body safely even if status code != 200
      final data = DoctorResponseModel.fromJson(response.data);

      // Check if API returned success = true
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
  Future<Either<Failure, List<DoctorEntity>>> getNearestDoctors() async {
    try {
      var response = await dioService.get(
        "api/Customer/Doctors/GetNearestDoctors",
      );
      var data = DoctorResponseModel.fromJson(response.data);

      if (data.success!) {
        List<DoctorEntity> entities =
            (data.data?.map((e) => e.toEntity()).toList() ?? []);
        return Right(entities);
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
  Future<Either<Failure, DoctorDetailsEntity>> getDoctorDeatils({
    required int doctorID,
  }) async {
    try {
      var response = await dioService.get(
        "api/Customer/Doctors/DoctorDetails/$doctorID",
      );
      var data = DoctorDetailsResponseModel.fromJson(response.data);

      if (data.success!) {
        DoctorDetailsEntity doctor =
            data.data ??
            const DoctorDetailsEntity(
              id: null,
              fullName: null,
              userId: null,
              email: null,
              phoneNumber: null,
              address: null,
              about: null,
              rating: null,
              pricePerHour: null,
              experienceYears: null,
              imgUrl: null,
              reviewsCount: null,
              specialities: null,
              licenses: null,
              latitude: null,
              langtude: null,
              bookingCount: null,
              availableSlots: null,
              reviews: null,
            );
        return Right(doctor);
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

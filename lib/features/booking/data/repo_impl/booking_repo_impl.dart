import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/core/network/dio_service.dart';
import 'package:cure_app/features/Doctors/domain/entities/available_slot_entity.dart';
import 'package:cure_app/features/booking/data/models/create_booking_response_model/create_booking_response_model.dart';
import 'package:cure_app/features/booking/domain/entities/create_booking_entity.dart';
import 'package:cure_app/features/booking/domain/repo/booking_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class BookingRepoImpl implements BookingRepo {
  final DioService dioService;

  BookingRepoImpl({required this.dioService});
  @override
  Future<Either<Failure, CreateBookingEntity>> bookWithStripe({
    required int doctorId,
    required int slotId,
    required num amount,
    required String appointmentAt,
  }) async {
    try {
      var response = await dioService.post(
        "api/Customer/Booking/CreateBooking",
        data: {
          "DoctorId": doctorId,
          "SlotId": slotId,
          "Amount": amount,
          "Payment": 1,
          "Status": 0,
          "AppointmentAt": appointmentAt,
        },
      );
      var data = CreateBookingResponseModel.fromJson(response.data);

      if (data.success!) {
        CreateBookingEntity bookingEntity = (data.data!);
        return Right(bookingEntity);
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
  Future<Either<Failure, CreateBookingEntity>> bookWithPayPal({
    required int doctorId,
    required int slotId,
    required num amount,
    required String appointmentAt,
  }) async {
    try {
      var response = await dioService.post(
        "api/Customer/Booking/CreateBooking",
        data: {
          "DoctorId": doctorId,
          // "PatientId": 1,
          "SlotId": slotId,
          "Amount": amount,
          "Payment": 0,
          "Status": 0,
          "AppointmentAt": appointmentAt,
        },
      );
      var data = CreateBookingResponseModel.fromJson(response.data);

      if (data.success!) {
        CreateBookingEntity bookingEntity = (data.data!);
        return Right(bookingEntity);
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
  Future<Either<Failure, List<CreateBookingEntity>>> searchBooking({
    required String date,
  }) async {
    try {
      var response = await dioService.get(
        "api/Customer/Booking/BookingSearch?FromDate=$date",
      );
      var success = response.data["success"];
      if (success) {
        List<CreateBookingEntity> bookings = (response.data["data"] as List)
            .map(
              (element) => CreateBookingEntity(
                id: element["id"],
                doctorId: element["doctorId"],
                doctorName: element["doctorName"],
                doctorSpeciality: element["doctorSpeciality"],
                doctorImg: element["doctorImg"],
                patientId: element["patientId"],
                patientName: element["patientName"],
                payment: element["payment"],
                status: element["status"],
                paymentUrl: element["paymentUrl"],
                appointmentAt: element["appointmentAt"],
              ),
            )
            .toList();

        return Right(bookings);
      } else if (!success &&
          response.data["message"] ==
              "No bookings found matching the criteria.") {
        return const Right([]);
      } else {
        var message = response.data["message"];
        return Left(ServerFailure(message: message));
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
  Future<Either<Failure, List<AvailableSlotEntity>>> getAvailableSlots({
    required int doctorId,
  }) async {
    try {
      var response = await dioService.get(
        "api/Customer/Booking/DoctorAvailability/$doctorId",
      );
      var success = response.data["success"];
      if (success) {
        List<AvailableSlotEntity> slots = (response.data["data"] as List)
            .map(
              (element) => AvailableSlotEntity(
                id: element["id"],
                doctorId: element["doctorId"],
                books: element["books"],
                dateTime: element["dateTime"],
                doctor: element["doctor"],
                endTime: element["endTime"],
                isBooked: element["isBooked"],
                startTime: element["startTime"],
              ),
            )
            .toList();

        return Right(slots);
      } else if (!success &&
          response.data["message"] ==
              "No bookings found matching the criteria.") {
        return const Right([]);
      } else {
        var message = response.data["message"];
        return Left(ServerFailure(message: message));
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
  Future<Either<Failure, CreateBookingEntity>> cancelBooking({
    required int bookingID,
  }) async {
    try {
      var response = await dioService.put(
        "api/Customer/Booking/CancelBooking/$bookingID",
      );
      var success = response.data["success"];
      if (success) {
        CreateBookingEntity booking = CreateBookingEntity(
          id: response.data["data"]["id"],
          doctorId: response.data["data"]["doctorId"],
          doctorName: response.data["data"]["doctorName"],
          doctorSpeciality: response.data["data"]["doctorSpeciality"],
          doctorImg: response.data["data"]["doctorImg"],
          patientId: response.data["data"]["patientId"],
          patientName: response.data["data"]["patientName"],
          payment: response.data["data"]["payment"],
          status: response.data["data"]["status"],
          paymentUrl: response.data["data"]["paymentUrl"],
          appointmentAt: response.data["data"]["appointmentAt"],
        );

        return Right(booking);
      } else {
        var message = response.data["message"];
        return Left(ServerFailure(message: message));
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
  Future<Either<Failure, CreateBookingEntity>> rescheduleBooking({
    required int bookingID,
    required String appointmentAt,
  }) async {
    try {
      var response = await dioService.put(
        "api/Customer/Booking/RescheduleBooking/$bookingID",
        data: '"$appointmentAt"', // <-- send raw string with quotes
        options: Options(contentType: Headers.textPlainContentType),
      );
      var success = response.data["success"];
      if (success) {
        CreateBookingEntity booking = CreateBookingEntity(
          id: response.data["data"]["id"],
          doctorId: response.data["data"]["doctorId"],
          doctorName: response.data["data"]["doctorName"],
          doctorSpeciality: response.data["data"]["doctorSpeciality"],
          doctorImg: response.data["data"]["doctorImg"],
          patientId: response.data["data"]["patientId"],
          patientName: response.data["data"]["patientName"],
          payment: response.data["data"]["payment"],
          status: response.data["data"]["status"],
          paymentUrl: response.data["data"]["paymentUrl"],
          appointmentAt: response.data["data"]["appointmentAt"],
        );

        return Right(booking);
      } else {
        var message = response.data["message"];
        return Left(ServerFailure(message: message));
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
  Future<Either<Failure, CreateBookingEntity>> bookCash({
    required int doctorId,
    required int slotId,
    required num amount,
    required String appointmentAt,
  }) async {
    try {
      var response = await dioService.post(
        "api/Customer/Booking/CreateBooking",
        data: {
          "DoctorId": doctorId,
          "SlotId": slotId,
          "Amount": amount,
          "Payment": 2,
          "Status": 0,
          "AppointmentAt": appointmentAt,
        },
      );
      var data = CreateBookingResponseModel.fromJson(response.data);

      if (data.success!) {
        CreateBookingEntity bookingEntity = (data.data!);
        return Right(bookingEntity);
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

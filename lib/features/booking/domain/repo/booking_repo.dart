import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/Doctors/domain/entities/available_slot_entity.dart';
import 'package:cure_app/features/booking/domain/entities/create_booking_entity.dart';
import 'package:dartz/dartz.dart';

abstract class BookingRepo {
  Future<Either<Failure, CreateBookingEntity>> bookWithStripe({
    required int doctorId,
    required int slotId,
    required num amount,
    required String appointmentAt,
  });

  Future<Either<Failure, CreateBookingEntity>> bookCash({
    required int doctorId,
    required int slotId,
    required num amount,
    required String appointmentAt,
  });

  Future<Either<Failure, List<AvailableSlotEntity>>> getAvailableSlots({
    required int doctorId,
  });

  Future<Either<Failure, CreateBookingEntity>> bookWithPayPal({
    required int doctorId,
    required int slotId,
    required num amount,
    required String appointmentAt,
  });

  Future<Either<Failure, List<CreateBookingEntity>>> searchBooking({
    required String date,
  });

  Future<Either<Failure, CreateBookingEntity>> rescheduleBooking({
    required int bookingID,
    required String appointmentAt,
  });

  Future<Either<Failure, CreateBookingEntity>> cancelBooking({
    required int bookingID,
  });
}

import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/booking/domain/entities/create_booking_entity.dart';
import 'package:cure_app/features/booking/domain/repo/booking_repo.dart';
import 'package:dartz/dartz.dart';

class CancelAppointmentUseCase {
  final BookingRepo repo;

  CancelAppointmentUseCase({required this.repo});
  Future<Either<Failure, CreateBookingEntity>> cancelBooking({
    required int bookingID,
  }) async {
    return repo.cancelBooking(bookingID: bookingID);
  }
}

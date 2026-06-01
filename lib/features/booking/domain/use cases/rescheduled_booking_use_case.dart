import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/booking/domain/entities/create_booking_entity.dart';
import 'package:cure_app/features/booking/domain/repo/booking_repo.dart';
import 'package:dartz/dartz.dart';

class RescheduleBookingUseCase {
  final BookingRepo repo;

  RescheduleBookingUseCase({required this.repo});
  Future<Either<Failure, CreateBookingEntity>> rescheduleBooking({
    required int bookingID,
    required String appointmentAt,
  }) async {
    return repo.rescheduleBooking(
      bookingID: bookingID,
      appointmentAt: appointmentAt,
    );
  }
}

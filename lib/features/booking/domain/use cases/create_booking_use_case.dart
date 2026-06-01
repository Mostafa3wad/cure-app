import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/booking/domain/entities/create_booking_entity.dart';
import 'package:cure_app/features/booking/domain/repo/booking_repo.dart';
import 'package:dartz/dartz.dart';

class CreateBookingUseCase {
  final BookingRepo repo;

  CreateBookingUseCase({required this.repo});
  Future<Either<Failure, CreateBookingEntity>> createBooking({
   required bool isStripe,
   required bool isPayPal,
    required int doctorId,
    required int slotId,
    required num amount,
    required String appointmentAt,
    required bool isCash,
  }) async {
    return (isStripe)
        ? repo.bookWithStripe(
            doctorId: doctorId,
            slotId: slotId,
            amount: amount,
            appointmentAt: appointmentAt,
          )
        : (isCash)
        ? repo.bookCash(
            doctorId: doctorId,
            slotId: slotId,
            amount: amount,
            appointmentAt: appointmentAt,
          )
        : repo.bookWithPayPal(
            doctorId: doctorId,
            slotId: slotId,
            amount: amount,
            appointmentAt: appointmentAt,
          );
  }
}

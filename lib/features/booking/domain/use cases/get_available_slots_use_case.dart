import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/Doctors/domain/entities/available_slot_entity.dart';
import 'package:cure_app/features/booking/domain/repo/booking_repo.dart';
import 'package:dartz/dartz.dart';

class GetAvailableSlotsUseCase {
  final BookingRepo repo;

  GetAvailableSlotsUseCase({required this.repo});
  Future<Either<Failure, List<AvailableSlotEntity>>> getAvailableSlots({
    required int doctorId,
  }) async {
    return await repo.getAvailableSlots(doctorId: doctorId);
  }
}

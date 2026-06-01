import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/booking/domain/entities/create_booking_entity.dart';
import 'package:cure_app/features/booking/domain/repo/booking_repo.dart';
import 'package:dartz/dartz.dart';

class SearchBookingUseCase {
  final BookingRepo repo;

  SearchBookingUseCase({required this.repo});

  Future<Either<Failure, List<CreateBookingEntity>>> search({
    required String date,
  }) async {
    return await repo.searchBooking(date: date);
  }
}

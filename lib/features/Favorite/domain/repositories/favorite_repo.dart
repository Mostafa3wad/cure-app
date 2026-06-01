import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_enitiy.dart';
import 'package:dartz/dartz.dart';

abstract class FavoriteRepo {
  Future<Either<Failure, List<DoctorEntity>>> getFavoriteDoctors();
  Future<Either<Failure, String>> favouriteAndUnFavourite({
    required int doctorID,
  });
}

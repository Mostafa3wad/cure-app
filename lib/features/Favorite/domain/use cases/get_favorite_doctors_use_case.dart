import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_enitiy.dart';
import 'package:cure_app/features/Favorite/domain/repositories/favorite_repo.dart';
import 'package:dartz/dartz.dart';

class GetFavoriteDoctorsUseCase {
  final FavoriteRepo repo;

  GetFavoriteDoctorsUseCase({required this.repo});
  Future<Either<Failure, List<DoctorEntity>>>
  getFavoriteDoctorsUseCase() async {
    return await repo.getFavoriteDoctors();
  }
}

import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/Favorite/domain/repositories/favorite_repo.dart';
import 'package:dartz/dartz.dart';

class ChangeFavoriteUseCase {
  final FavoriteRepo repo;

  ChangeFavoriteUseCase({required this.repo});
  Future<Either<Failure, String>> changeFavoriteUseCase({
    required int doctorID,
  }) async {
    return await repo.favouriteAndUnFavourite(doctorID: doctorID);
  }
}

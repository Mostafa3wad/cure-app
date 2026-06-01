import 'package:cure_app/features/payment/domain/entities/card_entity.dart';
import 'package:cure_app/features/payment/domain/repositories/payment_repo.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';

class GetCardsUsecase {
  final PaymentRepo repo;

  GetCardsUsecase(this.repo);

  Future<Either<Failure, List<CardEntity>>> call() async =>
      await repo.getCards();
}

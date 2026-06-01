import 'package:cure_app/features/payment/domain/entities/add_card_entity.dart';
import 'package:cure_app/features/payment/domain/entities/card_entity.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';

abstract class PaymentRepo {
  Future<Either<Failure, List<CardEntity>>> getCards();
  Future<Either<Failure, CardEntity>> addCard(AddCardEntity card);
  Future<Either<Failure, Unit>> deleteCard(int cardId);
}

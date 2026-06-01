import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/payment/domain/entities/add_card_entity.dart';
import 'package:cure_app/features/payment/domain/entities/card_entity.dart';
import 'package:cure_app/features/payment/domain/repositories/payment_repo.dart';
import 'package:dartz/dartz.dart';

class AddCardUsecase {
  final PaymentRepo repo;
  AddCardUsecase(this.repo);

  Future<Either<Failure, CardEntity>> call(AddCardEntity card) async =>
      await repo.addCard(card);
}

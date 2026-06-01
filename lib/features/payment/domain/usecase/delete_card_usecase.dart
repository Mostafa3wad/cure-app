import 'package:cure_app/features/payment/domain/repositories/payment_repo.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';

class DeleteCardUsecase {
  final PaymentRepo repo;

  DeleteCardUsecase(this.repo);

  Future<Either<Failure, Unit>> call({required int cardId}) async =>
      await repo.deleteCard(cardId);
}

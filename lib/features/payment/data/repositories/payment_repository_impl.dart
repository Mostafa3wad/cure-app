import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/core/network/network_info.dart';
import 'package:cure_app/features/payment/data/datasources/remote/payment_remote_datasoures.dart';
import 'package:cure_app/features/payment/data/models/add_card_models.dart';
import 'package:cure_app/features/payment/domain/entities/add_card_entity.dart';
import 'package:cure_app/features/payment/domain/entities/card_entity.dart';
import 'package:cure_app/features/payment/domain/repositories/payment_repo.dart';
import 'package:dartz/dartz.dart';

class PaymentRepositoryImpl implements PaymentRepo {
  final PaymentRemoteDatasoures paymentRemoteDatasoures;
  final NetworkInfo networkInfo;

  PaymentRepositoryImpl(this.paymentRemoteDatasoures, this.networkInfo);

  @override
  Future<Either<Failure, CardEntity>> addCard(AddCardEntity card) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteCard = await paymentRemoteDatasoures.addCard(
          AddCardModels(
            providerToken: card.providerToken,
            methodName: card.methodName,
            last3: card.last3,
            brand: card.brand,
            expMonth: card.expMonth,
            expYear: card.expYear,
          ),
        );
        return Right(remoteCard);
      } catch (e) {
        return Left(PaymentFailure(message: e.toString()));
      }
    } else {
      return const Left(OfflineFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteCard(int cardId) async {
    if (await networkInfo.isConnected) {
      try {
        final remotedelete = await paymentRemoteDatasoures.deleteCard(cardId);
        return Right(remotedelete);
      } catch (e) {
        return Left(PaymentFailure(message: e.toString()));
      }
    } else {
      return const Left(OfflineFailure());
    }
  }

  @override
  Future<Either<Failure, List<CardEntity>>> getCards() async {
    if (await networkInfo.isConnected) {
      try {
        final remoteCards = await paymentRemoteDatasoures.getCards();
        return Right(remoteCards);
      } catch (e) {
        return Left(PaymentFailure(message: e.toString()));
      }
    } else {
      return const Left(OfflineFailure());
    }
  }
}

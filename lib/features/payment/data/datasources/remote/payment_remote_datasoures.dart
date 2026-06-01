import 'package:cure_app/core/network/api_endpoints.dart';
import 'package:cure_app/features/payment/data/models/card_models.dart';
import 'package:dartz/dartz.dart';
import '../../../../../core/error/exceptions.dart';
import '../../../../../core/network/dio_service.dart';
import '../../models/add_card_models.dart';

class PaymentRemoteDatasoures {
  final DioService dioService;

  PaymentRemoteDatasoures(this.dioService);

  Future<List<CardModels>> getCards() async {
    final response = await dioService.get(ApiEndpoints.getCards);

    if (response.statusCode == 200) {
      final data = response.data;
      final listJson = (data['data'] ?? []) as List<dynamic>;
      return listJson
          .map((e) => CardModels.fromJson(e as Map<String, dynamic>))
          .toList();
    } else {
      throw ServerException(response.data);
    }
  }

  Future<CardModels> addCard(AddCardModels card) async {
    final response = await dioService.post(
      ApiEndpoints.addCard,
      data: card.toJson(),
    );

    if (response.statusCode == 200) {
      final data = response.data;
      return CardModels.fromJson(data['data']);
    } else {
      throw ServerException(response.data['message']);
    }
  }

  Future<Unit> deleteCard(int cardId) async {
    final response = await dioService.delete(
      '${ApiEndpoints.deleteCard}$cardId',
    );
    if (response.statusCode == 200) {
      return Future.value(unit);
    } else {
      throw ServerException(response.data);
    }
  }
}

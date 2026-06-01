import 'package:cure_app/features/payment/domain/entities/card_entity.dart';

class CardModels extends CardEntity {
  const CardModels({
    required super.id,
    required super.methodName,
    required super.last3,
    required super.brand,
    required super.expMonth,
    required super.expYear,
    required super.isEnabled,
    required super.createdAt,
  });

  factory CardModels.fromJson(Map<String, dynamic> json) {
    return CardModels(
      id: json['id'],
      methodName: json['methodName'],
      last3: json['last3'],
      brand: json['brand'],
      expMonth: json['expMonth'],
      expYear: json['expYear'],
      isEnabled: json['isEnabled'],
      createdAt: json['createdAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'methodName': methodName,
      'last3': last3,
      'brand': brand,
      'expMonth': expMonth,
      'expYear': expYear,
      'isEnabled': isEnabled,
      'createdAt': createdAt,
    };
  }
}

import 'package:cure_app/features/payment/domain/entities/add_card_entity.dart';

class AddCardModels extends AddCardEntity {
  const AddCardModels({
    required super.providerToken,
    required super.methodName,
    required super.last3,
    required super.brand,
    required super.expMonth,
    required super.expYear,
  });

  // factory AddCardModels.fromJson(Map<String, dynamic> json) {
  //   return AddCardModels(
  //     providerToken: json['providerToken'],
  //     methodName: json['methodName'],
  //     last3: json['last3'],
  //     brand: json['brand'],
  //     expMonth: json['expMonth'],
  //     expYear: json['expYear'],
  //   );
  // }

  Map<String, dynamic> toJson() {
    return {
      'providerToken': providerToken,
      'methodName': methodName,
      'last3': last3,
      'brand': brand,
      'expMonth': expMonth,
      'expYear': expYear,
    };
  }
}

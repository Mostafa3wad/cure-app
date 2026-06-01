import 'package:equatable/equatable.dart';

class AddCardEntity extends Equatable {
  final String methodName;
  final String providerToken;
  final String last3;
  final String brand;
  final int expMonth;
  final int expYear;

  const AddCardEntity({
    required this.providerToken,
    required this.methodName,
    required this.last3,
    required this.brand,
    required this.expMonth,
    required this.expYear,
  });

  @override
  List<Object?> get props => [
    methodName,
    last3,
    brand,
    expMonth,
    expYear,
    providerToken,
  ];
}

import 'package:equatable/equatable.dart';

class CardEntity extends Equatable {
  final int id;
  final String methodName;
  final String last3;
  final String brand;
  final int expMonth;
  final int expYear;
  final bool isEnabled;
  final String createdAt;

  const CardEntity({
    required this.id,
    required this.methodName,
    required this.last3,
    required this.brand,
    required this.expMonth,
    required this.expYear,
    required this.isEnabled,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    methodName,
    last3,
    brand,
    expMonth,
    expYear,
    isEnabled,
    createdAt,
  ];
}

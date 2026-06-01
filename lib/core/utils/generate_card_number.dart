import 'dart:math';

String generateCardNumber(String cardType) {
  final random = Random();
  String firstDigit = cardType == 'visa' ? '4' : '5';
  String rest = List.generate(3, (_) => random.nextInt(10).toString()).join();
  String rest2 = List.generate(4, (_) => random.nextInt(10).toString()).join();

  return '$firstDigit$rest •••• •••• $rest2';
}

part of 'payment_cubit.dart';

sealed class PaymentState extends Equatable {
  const PaymentState();

  @override
  List<Object> get props => [];
}

final class PaymentInitial extends PaymentState {}

final class CardsLoading extends PaymentState {}

final class GetCardSuccess extends PaymentState {
  final List<CardEntity> cards;
  const GetCardSuccess(this.cards);

  @override
  List<Object> get props => [cards];
}

final class AddCardLoading extends PaymentState {}

final class AddCardSuccess extends PaymentState {}

final class DeleteCardLoading extends PaymentState {
  final List<CardEntity> cards;
  const DeleteCardLoading(this.cards);

  @override
  List<Object> get props => [cards];
}

final class DeleteCardSuccess extends PaymentState {
  final List<CardEntity> cards;
  const DeleteCardSuccess(this.cards);

  @override
  List<Object> get props => [cards];
}

final class PaymentError extends PaymentState {
  final String message;
  const PaymentError(this.message);
}

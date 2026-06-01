import 'package:bloc/bloc.dart';
import 'package:cure_app/features/payment/domain/entities/add_card_entity.dart';
import 'package:cure_app/features/payment/domain/usecase/add_card_usecase.dart';
import 'package:cure_app/features/payment/domain/usecase/delete_card_usecase.dart';
import 'package:cure_app/features/payment/domain/usecase/get_cards_usecase.dart';
import 'package:equatable/equatable.dart';

import '../../domain/entities/card_entity.dart';

part 'payment_state.dart';

class PaymentCubit extends Cubit<PaymentState> {
  PaymentCubit(
    this._addCardUsecase,
    this._deleteCardUsecase,
    this._getCardsUsecase,
  ) : super(PaymentInitial());

  final AddCardUsecase _addCardUsecase;
  final DeleteCardUsecase _deleteCardUsecase;
  final GetCardsUsecase _getCardsUsecase;
  List<CardEntity> allcards = [];

  void getAllCards() async {
    if (!isClosed) emit(CardsLoading());
    final result = await _getCardsUsecase();
    if (!isClosed) {
      result.fold((failure) => emit(PaymentError(failure.message)), (cards) {
        allcards = cards;
        emit(GetCardSuccess(cards));
      });
    }
  }

  void deleteCard(int cardID) async {
    if (!isClosed) emit(DeleteCardLoading(allcards));
    final result = await _deleteCardUsecase(cardId: cardID);
    if (!isClosed) {
      result.fold((failure) => emit(PaymentError(failure.message)), (success) {
        allcards.removeWhere((card) => card.id == cardID);
        emit(DeleteCardSuccess(allcards));
      });
    }
  }

  void addCard(AddCardEntity card) async {
    if (!isClosed) emit(AddCardLoading());
    final result = await _addCardUsecase(card);
    if (!isClosed) {
      result.fold((failure) => emit(PaymentError(failure.message)), (card) {
        allcards.add(card);
        emit(AddCardSuccess());
      });
    }
  }
}

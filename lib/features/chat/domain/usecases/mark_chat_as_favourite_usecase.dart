import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/chat/domain/repositories/chat_repository.dart';
import 'package:dartz/dartz.dart';

class MarkChatAsFavouriteUsecase {
  final ChatRepository _chatRepository;

  MarkChatAsFavouriteUsecase(this._chatRepository);
  Future<Either<Failure, Unit>> call({
    required String receiverId,
    required String chatId,
  }) async {
    return await _chatRepository.markChatAsFavourite(
      receiverId: receiverId,
      chatId: chatId,
    );
  }
}

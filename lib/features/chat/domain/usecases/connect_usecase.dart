import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/chat/domain/repositories/chat_repository.dart';
import 'package:dartz/dartz.dart';

class ConnectUsecase {
  final ChatRepository _chatRepository;

  ConnectUsecase(this._chatRepository);

  Future<Either<Failure, Unit>> call({
    required int chatId,
    required String userId,
  }) async {
    return await _chatRepository.connect(chatId: chatId, userId: userId);
  }
}

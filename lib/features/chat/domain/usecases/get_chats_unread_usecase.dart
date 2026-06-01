import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/chat/domain/entities/chat_list_entity.dart';
import 'package:cure_app/features/chat/domain/repositories/chat_repository.dart';
import 'package:dartz/dartz.dart';

class GetChatsUnreadUsecase {
  final ChatRepository _chatRepository;

  GetChatsUnreadUsecase(this._chatRepository);

  Future<Either<Failure, List<ChatListEntity>>> call() async {
    return await _chatRepository.getChatsUnRead();
  }
}

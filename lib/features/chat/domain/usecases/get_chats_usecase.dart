import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/chat/domain/entities/chat_list_entity.dart';
import 'package:cure_app/features/chat/domain/repositories/chat_repository.dart';
import 'package:dartz/dartz.dart';

class GetChatsUsecase {
  final ChatRepository _chatRepository;

  GetChatsUsecase(this._chatRepository);

  Future<Either<Failure, List<ChatListEntity>>> call({String? search}) async {
    return await _chatRepository.getChats(search: search);
  }
}

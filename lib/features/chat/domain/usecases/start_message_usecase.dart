import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/chat/domain/entities/chat_details_entity.dart';
import 'package:cure_app/features/chat/domain/repositories/chat_repository.dart';
import 'package:dartz/dartz.dart';

class StartMessageUsecase {
  final ChatRepository _chatRepository;

  StartMessageUsecase(this._chatRepository);

  Future<Either<Failure, ChatDetailsEntity>> call({
    required String receiverId,
  }) async {
    return await _chatRepository.startChat(receiverId: receiverId);
  }
}

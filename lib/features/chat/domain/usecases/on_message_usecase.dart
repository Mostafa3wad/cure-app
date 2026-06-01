import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/chat/domain/entities/message_entity.dart';
import 'package:cure_app/features/chat/domain/repositories/chat_repository.dart';
import 'package:dartz/dartz.dart';

class OnMessageUsecase {
  final ChatRepository _chatRepository;

  OnMessageUsecase(this._chatRepository);

  Stream<Either<Failure, MessageEntity>> call() {
    return _chatRepository.onMessage();
  }
}

import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/chat/domain/entities/send_message_entity.dart';
import 'package:cure_app/features/chat/domain/repositories/chat_repository.dart';
import 'package:dartz/dartz.dart';

class SendMessageUsercase {
  final ChatRepository repository;

  SendMessageUsercase(this.repository);

  Future<Either<Failure, Unit>> call({required SendMessageEntity send}) async {
    return await repository.sendMessage(send: send);
  }
}

import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/chat/domain/repositories/chat_repository.dart';
import 'package:dartz/dartz.dart';

class DisconnectUsecase {
  final ChatRepository _chatRepository;

  DisconnectUsecase(this._chatRepository);

  Future<Either<Failure, Unit>> call() async {
    return await _chatRepository.disconnect();
  }
}

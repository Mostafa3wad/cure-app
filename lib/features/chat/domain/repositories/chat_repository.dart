import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/chat/data/models/chat_details_model.dart';
import 'package:cure_app/features/chat/domain/entities/chat_list_entity.dart';
import 'package:cure_app/features/chat/domain/entities/message_entity.dart';
import 'package:cure_app/features/chat/domain/entities/send_message_entity.dart';
import 'package:dartz/dartz.dart';

abstract class ChatRepository {
  Future<Either<Failure, ChatDetailsModel>> startChat({
    required String receiverId,
  });

  Future<Either<Failure, Unit>> sendMessage({required SendMessageEntity send});

  Future<Either<Failure, List<ChatListEntity>>> getChats({String? search});
  Future<Either<Failure, List<ChatListEntity>>> getChatsUnRead();
  Future<Either<Failure, List<ChatListEntity>>> getChatsSearch({
    required String searchQuery,
  });

  Future<Either<Failure, Unit>> markChatAsFavourite({
    required String receiverId,
    required String chatId,
  });

  // SignalR (realtime)
  Future<Either<Failure, Unit>> connect({
    required int chatId,
    required String userId,
  });
  Stream<Either<Failure, MessageEntity>> onMessage();

  Future<Either<Failure, Unit>> disconnect();
}

import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/chat/data/datasources/chate_remot_datasources.dart';
import 'package:cure_app/features/chat/data/models/chat_details_model.dart';
import 'package:cure_app/features/chat/data/models/send_message_model.dart';
import 'package:cure_app/features/chat/data/realtime/signalr_service.dart';
import 'package:cure_app/features/chat/domain/entities/chat_list_entity.dart';
import 'package:cure_app/features/chat/domain/entities/message_entity.dart';
import 'package:cure_app/features/chat/domain/entities/send_message_entity.dart';
import 'package:cure_app/features/chat/domain/repositories/chat_repository.dart';
import 'package:dartz/dartz.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDataSource remote;
  final SignalRService signalR;

  ChatRepositoryImpl({required this.remote, required this.signalR});

  Failure _map(Object e) => ServerFailure(message: e.toString());

  @override
  Future<Either<Failure, ChatDetailsModel>> startChat({
    required String receiverId,
  }) async {
    try {
      return Right(await remote.startChat(receiverId));
    } catch (e) {
      return Left(_map(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> sendMessage({
    required SendMessageEntity send,
  }) async {
    try {
      final SendMessageModel model = SendMessageModel(
        chatId: send.chatId,
        receiverId: send.receiverId,
        content: send.content,
        file: send.file,
      );
      return Right(await remote.sendMessage(message: model));
    } catch (e) {
      return Left(_map(e));
    }
  }

  @override
  Future<Either<Failure, List<ChatListEntity>>> getChats({
    String? search,
  }) async {
    try {
      return Right(await remote.getChats(search: search));
    } catch (e) {
      return Left(_map(e));
    }
  }

  @override
  Future<Either<Failure, List<ChatListEntity>>> getChatsUnRead() async {
    try {
      return Right(await remote.getChatsUnread());
    } catch (e) {
      return Left(_map(e));
    }
  }

  @override
  Future<Either<Failure, List<ChatListEntity>>> getChatsSearch({
    required String searchQuery,
  }) async {
    try {
      return Right(await remote.getChatsSearch(searchQuery));
    } catch (e) {
      return Left(_map(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> markChatAsFavourite({
    required String receiverId,
    required String chatId,
  }) async {
    try {
      return Right(
        await remote.markFavourite(receiverId: receiverId, chatId: chatId),
      );
    } catch (e) {
      return Left(_map(e));
    }
  }

  // SignalR
  @override
  Future<Either<Failure, Unit>> connect({
    required int chatId,
    required String userId,
  }) async {
    try {
      await signalR.connect(chatId: chatId, userId: userId);
      return const Right(unit);
    } catch (e) {
      return Left(_map(e));
    }
  }

  @override
  Stream<Either<Failure, MessageEntity>> onMessage() async* {
    await for (final m in signalR.messages) {
      yield Right(m);
    }
  }

  @override
  Future<Either<Failure, Unit>> disconnect() async {
    try {
      signalR.disconnect();
      return const Right(unit);
    } catch (e) {
      return Left(_map(e));
    }
  }
}

import 'package:cure_app/core/network/api_endpoints.dart';
import 'package:cure_app/core/network/dio_service.dart';
import 'package:cure_app/features/chat/data/models/chat_details_model.dart';
import 'package:cure_app/features/chat/data/models/send_message_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../models/chat_list_model.dart';

abstract class ChatRemoteDataSource {
  Future<ChatDetailsModel> startChat(String receiverId);
  Future<Unit> sendMessage({required SendMessageModel message});
  Future<List<ChatListModel>> getChats({String? search});
  Future<List<ChatListModel>> getChatsUnread();
  Future<List<ChatListModel>> getChatsSearch(String q);
  Future<List<ChatListModel>> getChatsSearchUnread(String q);
  Future<Unit> markFavourite({
    required String receiverId,
    required String chatId,
  });
}

class ChatRemoteDataSourceImpl implements ChatRemoteDataSource {
  final DioService dio;
  ChatRemoteDataSourceImpl(this.dio);

  @override
  Future<ChatDetailsModel> startChat(String receiverId) async {
    final response = await dio.post(
      ApiEndpoints.startChat,
      query: {'receiverId': receiverId},
    );
    if (response.statusCode == 200 && response.data != null) {
      final data = response.data['data'];
      return ChatDetailsModel.fromJson(data);
    } else {
      throw Exception(response.data['message']);
    }
  }

  @override
  Future<Unit> sendMessage({required SendMessageModel message}) async {
    final form = FormData.fromMap({
      'chatId': message.chatId,
      'ReceiverId': message.receiverId,
      'Content': message.content,
      // if (file != null)
      //   'File': await MultipartFile.fromFile(
      //     file.path,
      //     filename: path.basename(file.path),
      //   ),
    });
    await dio.post(ApiEndpoints.sendMessageRest, data: form);
    return Future.value(unit);
  }

  List<ChatListModel> _mapList(dynamic data) => (data as List)
      .map((e) => ChatListModel.fromJson(e as Map<String, dynamic>))
      .toList();

  @override
  Future<List<ChatListModel>> getChats({String? search}) async {
    final res = await dio.get(ApiEndpoints.getChats, query: {'search': search});
    return _mapList(res.data['data']['chatListDTOs'] ?? res.data);
  }

  @override
  Future<List<ChatListModel>> getChatsUnread() async {
    final res = await dio.get(ApiEndpoints.getChats, query: {'isUnRead': true});
    return _mapList(res.data['data']['chatListDTOs'] ?? res.data);
  }

  @override
  Future<List<ChatListModel>> getChatsSearch(String q) async {
    final res = await dio.get(ApiEndpoints.getChats, query: {'search': q});
    return _mapList(res.data['data'] ?? res.data);
  }

  @override
  Future<List<ChatListModel>> getChatsSearchUnread(String q) async {
    final res = await dio.get(
      ApiEndpoints.getChats,
      query: {'search': q, 'isUnRead': true},
    );

    return _mapList(res.data['data'] ?? res.data);
  }

  @override
  Future<Unit> markFavourite({
    required String receiverId,
    required String chatId,
  }) async {
    await dio.post(
      ApiEndpoints.markFavourite,
      data: {'receiverId': receiverId, 'chatId': chatId},
    );
    return unit;
  }
}

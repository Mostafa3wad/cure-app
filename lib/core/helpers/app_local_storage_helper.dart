import 'package:cure_app/core/models/user_model.dart';
import 'package:cure_app/features/chat/data/models/chat_list_model.dart';
import 'package:cure_app/features/chat/domain/entities/chat_list_entity.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:logger/logger.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'dart:convert';

class LocalStorageService {
  static final LocalStorageService _instance = LocalStorageService._internal();
  LocalStorageService._internal();
  factory LocalStorageService() => _instance;

  late Box _box;
  final Logger logger = Logger();

  static const _secureStorage = FlutterSecureStorage();
  static const _encryptionKeyKey = 'hive_encryption_key';

  Future<void> init({String boxName = 'appBox', bool isProd = false}) async {
    await Hive.initFlutter();

    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(UserModelAdapter());
    }
    String? encryptionKey = await _secureStorage.read(key: _encryptionKeyKey);
    if (encryptionKey == null) {
      final key = Hive.generateSecureKey();
      await _secureStorage.write(
        key: _encryptionKeyKey,
        value: base64UrlEncode(key),
      );
      encryptionKey = base64UrlEncode(key);
    }

    final encryptionKeyUint8List = base64Url.decode(encryptionKey);
    _box = await Hive.openBox(
      boxName,
      encryptionCipher: HiveAesCipher(encryptionKeyUint8List),
    );
  }

  Future<void> cacheUser(UserModel user) async {
    await _box.put('user', user);
    logger.i('User cached successfully');
  }

  UserModel? getCachedUser() {
    final raw = _box.get('user');
    logger.i('User cached successfully $raw.');
    return raw;
  }

  Future<void> deleteCachedUser() async {
    await _box.delete('user');
  }

  Future<void> deleteTokens() async {
    await _box.delete('access_token');
    await _box.delete('refresh_token');
  }

  Future<void> cacheChats(List<ChatListEntity> chats) async {
    final raw = chats.map((c) => c.toJson()).toList();
    await _box.put('chats', raw);
    logger.i('➡️ Chats cached successfully');
  }

  List<ChatListEntity>? getCachedChats() {
    final raw = _box.get('chats');
    if (raw == null) return [];
    return (raw as List)
        .map((e) => ChatListModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<void> cacheMessagesById({
    required Map<String, dynamic> messages,
    required String chatId,
  }) async {
    await _box.put('message$chatId', messages);
    logger.i('➡️ Messages cached successfully for chat $chatId');
  }

  Map<String, dynamic> getCachedMessagesById(String chatId) {
    final raw = _box.get('message$chatId');
    if (raw == null) return {};
    return Map<String, dynamic>.from(raw as Map);
  }

  Future<void> cacheTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await _box.put('access_token', accessToken);
    await _box.put('refresh_token', refreshToken);
  }

  Future<String?> getAccessToken() async => await _box.get('access_token');
  Future<String?> getRefreshToken() async => await _box.get('refresh_token');

  Future<void> clearAll() async {
    await _box.clear();
  }

  Future<void> cacheSearchHistory(String history) async {
    List<dynamic>? old = _box.get('chat_search_history');

    List<String> list = [];

    if (old != null) {
      list = old.cast<String>();
    }

    list.remove(history);

    list.insert(0, history);

    if (list.length > 3) {
      list = list.sublist(0, 3);
    }

    await _box.put('chat_search_history', list);

    logger.i('Search history updated: $list');
  }

  Future<List<String>> getSearchHistory() async {
    final data = _box.get('chat_search_history');
    if (data == null) return [];
    return (data as List).cast<String>();
  }
}

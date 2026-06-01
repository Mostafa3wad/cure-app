import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:cure_app/core/di/injection_container.dart';
import 'package:cure_app/core/helpers/app_local_storage_helper.dart';
import 'package:cure_app/core/logging/app_logger.dart';
import 'package:cure_app/features/chat/data/models/message_model.dart';
import 'package:cure_app/features/chat/domain/entities/chat_details_entity.dart';
import 'package:cure_app/features/chat/domain/entities/chat_list_entity.dart';
import 'package:cure_app/features/chat/domain/entities/message_entity.dart';
import 'package:cure_app/features/chat/domain/entities/send_message_entity.dart';
import 'package:cure_app/features/chat/domain/usecases/connect_usecase.dart';
import 'package:cure_app/features/chat/domain/usecases/disconnect_usecase.dart';
import 'package:cure_app/features/chat/domain/usecases/get_chats_unread_usecase.dart';
import 'package:cure_app/features/chat/domain/usecases/get_chats_usecase.dart';
import 'package:cure_app/features/chat/domain/usecases/mark_chat_as_favourite_usecase.dart';
import 'package:cure_app/features/chat/domain/usecases/on_message_usecase.dart';
import 'package:cure_app/features/chat/domain/usecases/send_message_usercase.dart';
import 'package:cure_app/features/chat/domain/usecases/start_message_usecase.dart';
import 'package:equatable/equatable.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit(
    this._connectUsecase,
    this._getChatsUsecase,
    this._onMessageUsecase,
    this._disconnectUsecase,
    this._startMessageUsecase,
    this._sendMessageUsercase,
    this._getChatsUnreadUsecase,
    this._markChatAsFavouriteUsecase,
  ) : super(ChatInitial());

  final ConnectUsecase _connectUsecase;
  final GetChatsUsecase _getChatsUsecase;
  final OnMessageUsecase _onMessageUsecase;
  final DisconnectUsecase _disconnectUsecase;
  final SendMessageUsercase _sendMessageUsercase;
  final StartMessageUsecase _startMessageUsecase;
  final GetChatsUnreadUsecase _getChatsUnreadUsecase;
  final MarkChatAsFavouriteUsecase _markChatAsFavouriteUsecase;
  final LocalStorageService _local = sl<LocalStorageService>();

  final List<String> selectedIds = [];

  StreamSubscription? _messagesSub;

  int lastReportedIndex = 0;

  ChatDetailsEntity? messages;
  List<ChatListEntity> chats = [];
  List<ChatListEntity> unReadChats = [];
  List<ChatListEntity> favoriteChats = [];

  // ====== Selection (UI helper) ======
  void chatSelect(String id) {
    emit(ChatInitial());
    if (selectedIds.contains(id)) {
      selectedIds.remove(id);
      if (selectedIds.isEmpty) {
        emit(ChatInitial());
        return;
      }
      if (!isClosed) emit(ChatSelected(selectedIds));
      return;
    }
    selectedIds.add(id);
    emit(ChatSelected(selectedIds));
  }

  void clearSelection() {
    selectedIds.clear();
    emit(ChatInitial());
  }

  // ====== Lists (All / Unread) ======
  Future<void> loadChats() async {
    emit(ChatLoading());
    final list = _local.getCachedChats() ?? [];
    if (list.isNotEmpty) {
      chats = list;
      emit(ChatLoaded(list));
    }
    emit(ChatLoaded(list));
    final res = await _getChatsUsecase();
    res.fold((f) => emit(LoadChatError(f.message)), (list) {
      chats = list;
      if (list.isNotEmpty) {
        _local.cacheChats(list);
      }
      if (!isClosed) emit(ChatLoaded(list));
    });
    await loadUnread();
    await loadFavorite();
  }

  Future<void> loadUnread() async {
    final res = await _getChatsUnreadUsecase();
    res.fold((f) => emit(LoadChatUnreadError(f.message)), (list) {
      unReadChats = list;
      if (unReadChats.isNotEmpty) {
        emit(ChatUnreadLoaded(list));
      }
    });
  }

  Future<void> loadFavorite() async {
    chats.map((e) => e.isFavouriteDoctor ? favoriteChats.add(e) : null);
    if (favoriteChats.isNotEmpty) emit(ChatFavouriteLoaded(favoriteChats));
  }

  List<String> searchHistory = [];
  void searchChat(String search) async {
    emit(ChatSearchLoading());
    final res = await _getChatsUsecase(search: search);
    res.fold(
      (f) {
        if (!isClosed) emit(LoadChatError(f.message));
      },
      (list) async {
        chats = list;
        _local.cacheSearchHistory(search);
        final his = await _local.getSearchHistory();
        searchHistory = his;
        if (!isClosed) emit(ChatSearchLoaded(list));
      },
    );
  }

  void getSearchHistory() async {
    final his = await _local.getSearchHistory();
    searchHistory = his;
    if (!isClosed) emit(ChatSearchHistoryLoaded());
  }

  // ====== Realtime ======
  Future<void> connectRealtime({
    required int chatId,
    required String userId,
  }) async {
    emit(const ChatConnecting());
    AppLogger logger = AppLogger();

    final res = await _connectUsecase(chatId: chatId, userId: userId);

    res.fold(
      (f) {
        if (!isClosed) emit(ChatConnectError(f.message));
      },
      (_) {
        if (!isClosed) emit(const ChatConnected());

        _onMessageUsecase().listen((either) {
          either.fold(
            (f) {
              logger.fatal(f.message.toString());
              if (!isClosed) emit(ChatConnectError(f.message));
            },
            (msg) {
              emit(const ChatConnecting());
              messages!.messageListDTO.add(msg);
              emit(GetMessagesSuccess(messages!));
            },
          );
        });
      },
    );
    // for (var i = 0; i < 15; i++) {
    //   await startChat(userId); // remove this
    // }
  }

  Future<void> disconnectRealtime() async {
    await _messagesSub?.cancel();
    await _disconnectUsecase();
  }

  // ====== Actions ======
  Future<void> startChat(String receiverId) async {
    if (!isClosed) emit(StartChatLoading());
    final list = _local.getCachedMessagesById(receiverId);
    if (list.isNotEmpty) {
      messages = ChatDetailsEntity.fromJson(list);
      if (!isClosed) emit(GetMessagesSuccess(messages!));
    }
    final res = await _startMessageUsecase(receiverId: receiverId);
    return res.fold(
      (f) {
        if (!isClosed) emit(ChatError(f.message));
      },
      (mess) {
        messages = mess;
        _local.cacheMessagesById(
          chatId: receiverId,
          messages: messages!.toJson(),
        );
        if (!isClosed) emit(GetMessagesSuccess(messages!));
      },
    );
  }

  Future<void> sendMessage({required SendMessageEntity send}) async {
    emit(SendMessageLoading());
    final newMsg = MessageModel(
      id: 0,
      isPatient: true,
      content: send.content,
      senderUserId: '',
      fileType: FileType.text,
      sentAt: DateTime.now().toIso8601String(),
      isRead: true,
    );
    messages!.messageListDTO.add(newMsg);
    emit(GetMessagesSuccess(messages!));
    final res = await _sendMessageUsercase(send: send);
    res.fold((f) => emit(ChatError(f.message)), (_) {
      messages!.messageListDTO.add(newMsg);
      emit(GetMessagesSuccess(messages!));
    });
  }

  Future<void> markAsFavourite({
    required String receiverId,
    required String chatId,
  }) async {
    final res = await _markChatAsFavouriteUsecase(
      receiverId: receiverId,
      chatId: chatId,
    );
    res.fold((f) => emit(ChatError(f.message)), (_) {});
  }

  @override
  Future<void> close() async {
    await _messagesSub?.cancel();
    await _disconnectUsecase();
    disconnectRealtime();

    return super.close();
  }
}

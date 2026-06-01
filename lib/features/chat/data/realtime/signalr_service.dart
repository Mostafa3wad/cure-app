import 'dart:async';
import 'package:cure_app/core/logging/app_logger.dart';
import 'package:cure_app/features/chat/domain/entities/message_entity.dart';
import 'package:signalr_core/signalr_core.dart';
import 'package:cure_app/core/di/injection_container.dart';
import 'package:cure_app/core/helpers/app_local_storage_helper.dart';
import 'package:cure_app/core/network/api_endpoints.dart';

import '../models/message_model.dart';

class SignalRService {
  final _local = sl<LocalStorageService>();
  HubConnection? _hub;
  AppLogger logger = AppLogger();

  final _controller = StreamController<MessageModel>.broadcast();
  Stream<MessageModel> get messages => _controller.stream;

  bool get isConnected => _hub?.state == HubConnectionState.connected;

  Future<void> connect({required int chatId, required String userId}) async {
    if (isConnected) return;

    _hub = HubConnectionBuilder()
        .withUrl(
          "${ApiEndpoints.hub}?userId=$userId&chatId=$chatId",
          HttpConnectionOptions(
            transport: HttpTransportType.webSockets,
            accessTokenFactory: () async => await _local.getAccessToken() ?? '',
          ),
        )
        .withAutomaticReconnect()
        .build();

    _hub!.on('ReceiveMessage', (args) {
      logger.warning('SingalR:$args');
      if (args == null || args.isEmpty) return;
      try {
        final String senderUserId = args[0] as String;
        final String content = args[1] ?? "";
        final sentAt = args.length > 2
            ? args[2] as String
            : DateTime.now().toIso8601String();
        final mediaUrl = args.length > 3 ? args[3] as String? : null;
        // final fileType = args.length > 4 ? args[4] as String? : null;

        MessageModel model = MessageModel(
          id: 0,
          isPatient: true,
          content: content,
          senderUserId: senderUserId,
          fileType: FileType.text,
          mediaUrl: mediaUrl,
          sentAt: sentAt,
          isRead: true,
        );
        _controller.add(model);
        logger.warning('SignalR map: $_controller');
      } catch (e) {
        logger.error(e.toString());
      }
    });

    _hub!.onreconnecting((error) {
      logger.error(error.toString());
    });

    _hub!.onreconnected((id) {
      logger.info('HUB RECONNECTED: $id');
    });

    await _hub!.start();
    logger.warning('HUB STATE: ${_hub!.state.toString()}');
  }

  Future<void> disconnect({bool dispose = false}) async {
    await _hub?.stop();
    if (dispose) {
      await _controller.close();
    }
  }
}

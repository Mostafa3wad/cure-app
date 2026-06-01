import 'dart:io';
import 'package:cure_app/features/chat/domain/entities/send_message_entity.dart';

class SendMessageModel extends SendMessageEntity {
  const SendMessageModel({
    required super.chatId,
    required super.receiverId,
    super.file,
    required super.content,
  });

  factory SendMessageModel.fromJson(Map<String, dynamic> json) {
    return SendMessageModel(
      chatId: json['chatId'],
      receiverId: json['ReceiverId'],
      file: json['File'] != null ? File(json['File']) : null,
      content: json['Content'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'chatId': chatId,
      'ReceiverId': receiverId,
      // 'File': file,
      'Content': content,
    };
  }
}

import 'dart:convert';

import 'package:cure_app/features/chat/domain/entities/message_entity.dart';

class MessageModel extends MessageEntity {
  const MessageModel({
    required super.id,
    required super.isPatient,
    required super.content,
    required super.senderUserId,
    required super.fileType,
    required super.sentAt,
    required super.isRead,
    super.mediaUrl,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      id: json['id'],
      fileType: FileType.values.byName(json['fileType']),
      isPatient: json['isPatient'],
      isRead: json['isRead'],
      mediaUrl: json['mediaUrl'],
      senderUserId: json['senderUserId'],
      sentAt: json['sentAt'],
      content: json['content'],
    );
  }

  static Map<String, dynamic> tryDecode(String s) {
    try {
      return Map<String, dynamic>.from(jsonDecode(s));
    } catch (_) {
      return {};
    }
  }
}

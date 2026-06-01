import 'dart:io';

import 'package:equatable/equatable.dart';

class SendMessageEntity extends Equatable {
  final int chatId;
  final String receiverId;
  final File? file;
  final String content;

  const SendMessageEntity({
    required this.chatId,
    required this.receiverId,
    this.file,
    required this.content,
  });

  @override
  List<Object?> get props => [chatId, receiverId, file, content];
}

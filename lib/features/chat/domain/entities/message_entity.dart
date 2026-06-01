import 'package:equatable/equatable.dart';

class MessageEntity extends Equatable {
  final int id;
  final bool isPatient;
  final String content;
  final String senderUserId;
  final String? mediaUrl;
  final FileType fileType;
  final String sentAt;
  final bool isRead;

  const MessageEntity({
    required this.id,
    required this.isPatient,
    required this.content,
    required this.senderUserId,
    required this.fileType,
    required this.sentAt,
    required this.isRead,
    this.mediaUrl,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'content': content,
      'senderUserId': senderUserId,
      'fileType': fileType.toString().replaceAll('FileType.', ''),
      'sentAt': sentAt,
      'isRead': isRead,
      'mediaUrl': mediaUrl,
      'isPatient': isPatient,
    };
  }

  @override
  List<Object?> get props => [
    id,
    isPatient,
    content,
    senderUserId,
    mediaUrl,
    fileType,
    sentAt,
    isRead,
  ];
}

enum FileType { text, image, audio }

import 'package:cure_app/features/chat/domain/entities/chat_list_entity.dart';

class ChatListModel extends ChatListEntity {
  const ChatListModel({
    required super.id,
    required super.doctorId,
    required super.doctorName,
    required super.patientId,
    required super.isFavouriteDoctor,
    required super.patientName,
    required super.createdAt,
    required super.unReadMessages,
    required super.lastReadAt,
    required super.lastMessageContent,
    required super.isLastMessageSentByPatient,
    required super.img,
  });
  factory ChatListModel.fromJson(Map<String, dynamic> json) {
    return ChatListModel(
      id: json['id'],
      doctorId: json['doctorId'],
      doctorName: json['doctorName'],
      patientId: json['patientId'],
      isFavouriteDoctor: json['isFavouriteDoctor'],
      patientName: json['patientName'],
      createdAt: json['createdAt'],
      unReadMessages: json['unReadMessages'],
      lastReadAt: json['lastReadAt'],
      lastMessageContent: json['lastMessageContent'],
      isLastMessageSentByPatient: json['isLastMessageSentByPatient'],
      img: json['img'],
    );
  }
}

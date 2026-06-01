import 'package:cure_app/features/chat/data/models/message_model.dart';
import 'package:cure_app/features/chat/domain/entities/chat_details_entity.dart';

class ChatDetailsModel extends ChatDetailsEntity {
  const ChatDetailsModel({
    required super.id,
    required super.image,
    required super.name,
    required super.senderId,
    required super.receiverId,
    required super.messageListDTO,
  });

  factory ChatDetailsModel.fromJson(Map<String, dynamic> json) {
    return ChatDetailsModel(
      id: json['id'],
      image: json['image'],
      name: json['name'],
      senderId: json['senderId'],
      receiverId: json['receiverId'],
      messageListDTO: (json['messageListDTO'] as List)
          .map((e) => MessageModel.fromJson(e))
          .toList(),
    );
  }

 

  @override
  List<Object?> get props => [
    id,
    image,
    name,
    senderId,
    receiverId,
    messageListDTO,
  ];
}

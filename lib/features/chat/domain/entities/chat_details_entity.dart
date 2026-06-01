import 'package:cure_app/features/chat/data/models/message_model.dart';
import 'package:cure_app/features/chat/domain/entities/message_entity.dart';
import 'package:equatable/equatable.dart';

class ChatDetailsEntity extends Equatable {
  final int id;
  final String image;
  final String name;
  final String senderId;
  final String receiverId;
  final List<MessageEntity> messageListDTO;

  const ChatDetailsEntity({
    required this.id,
    required this.image,
    required this.name,
    required this.senderId,
    required this.receiverId,
    required this.messageListDTO,
  });

  @override
  List<Object?> get props => [
    id,
    image,
    name,
    senderId,
    receiverId,
    messageListDTO,
  ];

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image': image,
      'name': name,
      'senderId': senderId,
      'receiverId': receiverId,
      'messageListDTO': messageListDTO.map((e) => e.toJson()).toList(),
    };
  }

  factory ChatDetailsEntity.fromJson(Map<String, dynamic> json) {
    return ChatDetailsEntity(
      id: json['id'],
      image: json['image'],
      name: json['name'],
      senderId: json['senderId'],
      receiverId: json['receiverId'],
      messageListDTO: (json['messageListDTO'] as List)
          .map((e) => MessageModel.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
    );
  }
}

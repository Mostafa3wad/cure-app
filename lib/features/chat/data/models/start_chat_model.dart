import 'package:cure_app/features/chat/domain/entities/start_chat_entity.dart';

class StartChatModel extends StartChatEntity {
  const StartChatModel({
    required super.id,
    required super.image,
    required super.name,
    required super.receiverId,
  });

  factory StartChatModel.fromJson(Map<String, dynamic> json) {
    return StartChatModel(
      id: json['id'],
      image: json['image'],
      name: json['name'],
      receiverId: json['receiverId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'image': image, 'name': name, 'receiverId': receiverId};
  }
}

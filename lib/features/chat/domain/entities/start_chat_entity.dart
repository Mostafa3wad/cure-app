import 'package:equatable/equatable.dart';

class StartChatEntity extends Equatable {
  final int id;
  final String image;
  final String name;
  final String receiverId;

  const StartChatEntity({
    required this.id,
    required this.image,
    required this.name,
    required this.receiverId,
  });

  @override
  List<Object?> get props => [id, image, name, receiverId];
}

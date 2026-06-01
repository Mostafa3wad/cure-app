import 'package:equatable/equatable.dart';

class ChatListEntity extends Equatable {
  final int id;
  final String doctorId;
  final String doctorName;
  final String patientId;
  final bool isFavouriteDoctor;
  final String patientName;
  final String createdAt;
  final int unReadMessages;
  final String lastReadAt;
  final String lastMessageContent;
  final bool isLastMessageSentByPatient;
  final String img;

  const ChatListEntity({
    required this.id,
    required this.doctorId,
    required this.doctorName,
    required this.patientId,
    required this.isFavouriteDoctor,
    required this.patientName,
    required this.createdAt,
    required this.unReadMessages,
    required this.lastReadAt,
    required this.lastMessageContent,
    required this.isLastMessageSentByPatient,
    required this.img,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'doctorId': doctorId,
      'doctorName': doctorName,
      'patientId': patientId,
      'isFavouriteDoctor': isFavouriteDoctor,
      'patientName': patientName,
      'createdAt': createdAt,
      'unReadMessages': unReadMessages,
      'lastReadAt': lastReadAt,
      'lastMessageContent': lastMessageContent,
      'isLastMessageSentByPatient': isLastMessageSentByPatient,
      'img': img,
    };
  }

  @override
  List<Object?> get props => [
    id,
    doctorId,
    doctorName,
    patientId,
    isFavouriteDoctor,
    patientName,
    createdAt,
    unReadMessages,
    lastReadAt,
    lastMessageContent,
    isLastMessageSentByPatient,
    img,
  ];
}

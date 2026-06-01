import 'package:cure_app/features/chat/presentation/widgets/chat_list_widgets/chat_card.dart';
import 'package:cure_app/features/chat/domain/entities/chat_list_entity.dart';
import 'package:flutter/material.dart';

class ChatListWidget extends StatelessWidget {
  const ChatListWidget({super.key, required this.chats});
  final List<ChatListEntity> chats;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: chats.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, i) => ChatCard(selectedIndex: i, chat: chats[i]),
    );
  }
}

import 'dart:developer';

import 'package:cure_app/features/chat/domain/entities/message_entity.dart';
import 'package:cure_app/features/chat/domain/entities/start_chat_entity.dart';
import 'package:cure_app/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:cure_app/features/chat/presentation/widgets/chat_widgets/chat_app_bar.dart';
import 'package:cure_app/features/chat/presentation/widgets/chat_widgets/message_bar.dart';
import 'package:cure_app/features/chat/presentation/widgets/chat_widgets/user_message_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../widgets/chat_widgets/doctor_message_widget.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key, required this.chat});
  final StartChatEntity chat;

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final _scroll = ScrollController();

  void _scrollToBottom({bool animated = true}) {
    if (!_scroll.hasClients) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (animated) {
        _scroll.animateTo(
          0,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      } else {
        _scroll.jumpTo(0);
      }
    });
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ChatCubit>().startChat(widget.chat.receiverId);
      log(widget.chat.id.toString());
      context.read<ChatCubit>().connectRealtime(
        chatId: widget.chat.id,
        userId: widget.chat.receiverId,
      );
    });
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ChatAppBar(
        doctorImg: widget.chat.image,
        doctorName: widget.chat.name,
      ),
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: BlocConsumer<ChatCubit, ChatState>(
          listener: (context, state) {
            if (state is GetMessagesSuccess) {
              _scrollToBottom();
            } else if (state is ChatError) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          builder: (context, state) {
            final cubit = context.watch<ChatCubit>();

            final messages = state is GetMessagesSuccess
                ? state.messages.messageListDTO
                : (cubit.messages?.messageListDTO ?? []);

            final isSending = state is SendMessageLoading;

            if (messages.isEmpty &&
                state is! ChatError &&
                cubit.messages == null) {
              return Column(
                children: [
                  const Expanded(
                    child: Center(child: CircularProgressIndicator()),
                  ),
                  MessageBar(
                    chatId: widget.chat.id,
                    receiverId: widget.chat.receiverId,
                    onSent: _scrollToBottom,
                  ),
                ],
              );
            }
            return Column(
              children: [
                Expanded(
                  child: NotificationListener<SizeChangedLayoutNotification>(
                    onNotification: (_) {
                      _scrollToBottom(animated: false);
                      return false;
                    },
                    child: SizeChangedLayoutNotifier(
                      child: ListView.separated(
                        controller: _scroll,
                        reverse: true,
                        padding: const EdgeInsets.all(16),
                        itemCount: messages.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 16),
                        itemBuilder: (context, index) {
                          final realIndex = messages.length - 1 - index;
                          final MessageEntity msg = messages[realIndex];

                          final isDoctor =
                              msg.senderUserId == widget.chat.receiverId;

                          return isDoctor
                              ? DoctorMessage(
                                  text: msg.content,
                                  time: msg.sentAt,
                                )
                              : UserMessage(
                                  text: msg.content,
                                  time: msg.sentAt,
                                );
                        },
                      ),
                    ),
                  ),
                ),
                if (isSending) const LinearProgressIndicator(minHeight: 2),
                MessageBar(
                  chatId: widget.chat.id,
                  receiverId: widget.chat.receiverId,
                  onSent: _scrollToBottom,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

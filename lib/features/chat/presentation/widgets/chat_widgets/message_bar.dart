import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/features/chat/domain/entities/send_message_entity.dart';
import 'package:cure_app/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MessageBar extends StatefulWidget {
  const MessageBar({
    super.key,
    required this.receiverId,
    required this.chatId,
    this.onSent,
  });
  final String receiverId;
  final Function()? onSent;
  final int chatId;

  @override
  State<MessageBar> createState() => _MessageBarState();
}

class _MessageBarState extends State<MessageBar> {
  final TextEditingController _massageController = TextEditingController();
  bool _hasText = false;

  @override
  void initState() {
    _massageController.addListener(() {
      final bool now = _massageController.text.trim().isNotEmpty;
      if (now != _hasText) setState(() => _hasText = now);
    });
    super.initState();
  }

  @override
  void dispose() {
    _massageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 30.h, top: 8),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: AppColours.naturalcolor[50],
                borderRadius: BorderRadius.circular(25),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _massageController,
                      decoration: const InputDecoration(
                        hintText: "Message",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: SvgPicture.asset(AppAssets.media),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: SvgPicture.asset(AppAssets.camera),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            decoration: const BoxDecoration(
              color: AppColours.primarycolor,
              borderRadius: BorderRadius.all(Radius.circular(9)),
            ),
            child: IconButton(
              icon: !_hasText
                  ? SvgPicture.asset(AppAssets.mic)
                  : SvgPicture.asset(AppAssets.send),
              onPressed: () {
                if (_hasText) {
                  context.read<ChatCubit>().sendMessage(
                    send: SendMessageEntity(
                      chatId: widget.chatId,
                      receiverId: widget.receiverId,
                      content: _massageController.text,
                    ),
                  );
                  _massageController.clear();
                }
                widget.onSent?.call();
              },
            ),
          ),
        ],
      ),
    );
  }
}

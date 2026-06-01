import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/core/utils/app_icon_button.dart';
import 'package:cure_app/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChatListAppBar extends StatelessWidget {
  const ChatListAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChatCubit, ChatState>(
      builder: (context, state) {
        if (state is ChatSelected) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new),
                      onPressed: () =>
                          context.read<ChatCubit>().clearSelection(),
                    ),
                    SizedBox(width: 16.w),
                    Text(
                      state.selectedIndex.length.toString(),
                      style: AppTextStyles.montserratH3Medium,
                    ),
                  ],
                ),

                Row(
                  children: [
                    AppIconButton(onTap: () {}, svgPath: AppAssets.bin),
                    AppIconButton(onTap: () {}, svgPath: AppAssets.pin),
                    AppIconButton(onTap: () {}, svgPath: AppAssets.mute),

                    _opsionButton(),
                  ],
                ),
              ],
            ),
          );
        }
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text('Chat', style: AppTextStyles.georgiaH3),
            ),
            _opsionButton(),
          ],
        );
      },
    );
  }

  _opsionButton() {
    return IconButton(icon: const Icon(Icons.more_vert), onPressed: () {});
  }
}

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cure_app/core/constants/route_names.dart';
import 'package:cure_app/core/network/api_endpoints.dart';
import 'package:cure_app/features/chat/domain/entities/chat_list_entity.dart';
import 'package:cure_app/features/chat/domain/entities/start_chat_entity.dart';
import 'package:cure_app/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theme/app_colours.dart';
import '../../../../../core/theme/app_text_styles.dart';

class ChatCard extends StatelessWidget {
  const ChatCard({super.key, this.selectedIndex, required this.chat});
  final int? selectedIndex;
  final ChatListEntity chat;

  @override
  Widget build(BuildContext context) {
    final chatCubit = context.read<ChatCubit>();
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Material(
        color: AppColours.naturalcolor[50],
        borderRadius: BorderRadius.circular(13.r),
        child: InkWell(
          onTap: () {
            if (chatCubit.selectedIds.isNotEmpty && selectedIndex != null) {
              chatCubit.chatSelect(selectedIndex.toString());
            } else {
              Navigator.pushNamed(
                context,
                RouteNames.chatDetail,
                arguments: StartChatEntity(
                  id: chat.id,
                  image: chat.img,
                  name: chat.doctorName,
                  receiverId: chat.doctorId,
                ),
              );
            }
          },
          onLongPress: () {
            if (selectedIndex != null) {
              chatCubit.chatSelect(selectedIndex.toString());
            }
          },
          borderRadius: BorderRadius.circular(13.r),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(13.r),
              border:
                  context.watch<ChatCubit>().selectedIds.contains(
                    selectedIndex.toString(),
                  )
                  ? Border.all(color: AppColours.naturalcolor, width: 1.w)
                  : null,
            ),
            height: 76.h,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 30.r,
                      backgroundColor: AppColours.naturalcolor[100],
                      backgroundImage: const AssetImage(
                        'assets/icons/person.png',
                      ),
                      child: chat.img.isNotEmpty
                          ? ClipOval(
                              child: CachedNetworkImage(
                                imageUrl: '${ApiEndpoints.baseUrl}${chat.img}',
                                width: 58.w,
                                height: 58.h,
                                fit: BoxFit.cover,
                              ),
                            )
                          : Container(),
                    ),
                    SizedBox(width: 8.w),
                    SizedBox(
                      width: 160.w,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          // DoctorName
                          Text(
                            chat.doctorName,
                            style: AppTextStyles.montserratButtonMedium,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          // Message
                          Text(
                            chat.isLastMessageSentByPatient
                                ? 'You: ${chat.lastMessageContent}'
                                : chat.lastMessageContent,
                            style: AppTextStyles.montserratCaption.copyWith(
                              overflow: TextOverflow.ellipsis,
                              color: AppColours.naturalcolor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      formatTime(chat.createdAt),
                      style: AppTextStyles.montserratSmallCaptionMedium
                          .copyWith(
                            color: chat.unReadMessages > 0
                                ? AppColours.successcolor
                                : AppColours.naturalcolor,
                          ),
                    ),
                    if (chat.unReadMessages > 0)
                      CircleAvatar(
                        radius: 11.r,
                        backgroundColor: AppColours.successcolor,
                        child: Text(
                          chat.unReadMessages.toString(),
                          style: AppTextStyles.montserratSmallCaption.copyWith(
                            color: AppColours.backgroundcolor,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

String formatTime(String dateString) {
  final date = DateTime.parse(dateString);

  final hour = date.hour % 12 == 0 ? 12 : date.hour % 12;
  final minute = date.minute.toString().padLeft(2, '0');
  final amPm = date.hour >= 12 ? 'PM' : 'AM';

  return "$hour:$minute $amPm";
}

import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:cure_app/features/chat/presentation/widgets/chat_list_widgets/chat_card.dart';
import 'package:cure_app/features/chat/presentation/widgets/search_widgets/chat_search_app_bar.dart';
import 'package:cure_app/features/chat/presentation/widgets/search_widgets/search_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_text_styles.dart';

class ChatSearchPage extends StatefulWidget {
  const ChatSearchPage({super.key});

  @override
  State<ChatSearchPage> createState() => _ChatSearchPageState();
}

class _ChatSearchPageState extends State<ChatSearchPage> {
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<ChatCubit>().getSearchHistory();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ChatSearchAppBar(),
            SearchTextField(
              searchController: searchController,
              onFieldSubmitted: (value) {
                context.read<ChatCubit>().searchChat(value);
              },
            ),
            BlocBuilder<ChatCubit, ChatState>(
              builder: (context, state) {
                final cubit = context.read<ChatCubit>();
                if (cubit.searchHistory.isNotEmpty) {
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16.0,
                          vertical: 8.0,
                        ),
                        child: Text('History', style: AppTextStyles.georgiaH3),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Wrap(
                          spacing: 14,
                          runSpacing: 16,
                          children: cubit.searchHistory
                              .map((e) => _historyContainer(e))
                              .toList(),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  );
                }
                return const SizedBox();
              },
            ),

            BlocBuilder<ChatCubit, ChatState>(
              builder: (context, state) {
                if (state is ChatSearchLoading) {
                  return const Expanded(
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                if (state is ChatSearchLoaded) {
                  return Expanded(
                    child: ListView.separated(
                      itemCount: state.chats.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemBuilder: (_, i) {
                        return Padding(
                          padding: EdgeInsets.only(top: i == 0 ? 20.h : 0),
                          child: ChatCard(chat: state.chats[i]),
                        );
                      },
                    ),
                  );
                }
                return const SizedBox();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _historyContainer(String title) {
    return InkWell(
      onTap: () {
        context.read<ChatCubit>().searchChat(title);
      },
      borderRadius: BorderRadius.circular(8.r),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 12.0),
        decoration: BoxDecoration(
          border: Border.all(color: AppColours.bordercolor),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.history, color: AppColours.naturalcolor),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.montserratButton.copyWith(
                color: AppColours.naturalcolor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

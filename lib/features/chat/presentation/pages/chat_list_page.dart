import 'package:cure_app/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:cure_app/features/chat/presentation/widgets/chat_list_widgets/chat_list_widget.dart';
import 'package:cure_app/features/chat/presentation/widgets/chat_list_widgets/chat_tab_bar.dart';
import 'package:cure_app/features/chat/presentation/widgets/search_widgets/search_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../widgets/chat_list_widgets/chat_list_app_bar.dart';

class ChatListPage extends StatefulWidget {
  const ChatListPage({super.key});

  @override
  State<ChatListPage> createState() => _ChatListPageState();
}

class _ChatListPageState extends State<ChatListPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _lastReportedIndex = 0;

  @override
  void initState() {
    _tabController = TabController(length: 3, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final cubit = context.read<ChatCubit>();
      cubit.loadChats();
    });

    _tabController.addListener(() {
      if (!_tabController.indexIsChanging &&
          _lastReportedIndex != _tabController.index) {
        _lastReportedIndex = _tabController.index;
        context.read<ChatCubit>().clearSelection();
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              const ChatListAppBar(),
              const SearchBarWidget(),
              ChatTabBar(tabController: _tabController),
              Expanded(
                child: BlocBuilder<ChatCubit, ChatState>(
                  builder: (context, state) {
                    final cubit = context.read<ChatCubit>();
                    if (state is ChatLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (state is ChatError) {
                      return Center(child: Text(state.message));
                    }
                    return TabBarView(
                      controller: _tabController,
                      children: [
                        cubit.chats.isNotEmpty
                            ? ChatListWidget(chats: cubit.chats)
                            : const Center(
                                child: Text(
                                  'Start chatting with your Doctor! ',
                                ),
                              ),
                        cubit.chats.isNotEmpty
                            ? ChatListWidget(chats: cubit.unReadChats)
                            : const SizedBox(),
                        ChatListWidget(chats: cubit.favoriteChats),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:cure_app/core/di/injection_container.dart';
import 'package:cure_app/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:cure_app/features/notifications/presentation/widgets/all_notifications_widget.dart';
import 'package:cure_app/features/notifications/presentation/widgets/notifications_empty_widget.dart';
import 'package:cure_app/features/notifications/presentation/widgets/notifications_shimmer_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../domain/entities/notification_entity.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key, this.notifications});
  final List<NotificationEntity>? notifications;

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  final NotificationsCubit _notificationsCubit = sl<NotificationsCubit>();

  @override
  void initState() {
    super.initState();
    _notificationsCubit.getNotifications();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _notificationsCubit,
      child: Scaffold(
        appBar: AppBar(title: const Text('Notifications')),
        body: BlocBuilder<NotificationsCubit, NotificationsState>(
          buildWhen: (previous, current) => current is GetNotificationsState,
          builder: (context, state) {
            if (state is GetNotificationsState) {
              if (state.isLoading) {
                return const CustomScrollView(
                  physics: NeverScrollableScrollPhysics(),
                  slivers: [NotificationsShimmerListWidget()],
                );
              } else if (state.notifications != null &&
                  state.notifications!.isNotEmpty) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.w),
                  child: AllNotificationsWidget(
                    notifications: state.notifications ?? [],
                  ),
                );
              } else if (state.notifications != null &&
                  state.notifications!.isEmpty) {
                return const NotificationsEmptyWidget();
              } else if (state.errormessage != null) {
                return Center(child: Text(state.errormessage!));
              }
            }
            return const CustomScrollView(
              physics: NeverScrollableScrollPhysics(),
              slivers: [NotificationsShimmerListWidget()],
            );
          },
        ),
      ),
    );
  }
}

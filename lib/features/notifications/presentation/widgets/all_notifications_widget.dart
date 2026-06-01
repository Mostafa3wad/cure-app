import 'package:cure_app/core/di/injection_container.dart';
import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/features/notifications/domain/entities/notification_entity.dart';
import 'package:cure_app/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:flutter/material.dart';
import 'notification_card.dart';
import 'package:intl/intl.dart';

class AllNotificationsWidget extends StatefulWidget {
  const AllNotificationsWidget({super.key, required this.notifications});
  final List<NotificationEntity> notifications;

  @override
  State<AllNotificationsWidget> createState() => _AllNotificationsWidgetState();
}

class _AllNotificationsWidgetState extends State<AllNotificationsWidget> {
  final NotificationsCubit _cubit = sl<NotificationsCubit>();
  bool? clicked;
  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    final today = widget.notifications.where((n) {
      final d = n.createdAt;
      return d.year == now.year && d.month == now.month && d.day == now.day;
    }).toList();

    final yesterday = widget.notifications.where((n) {
      final d = n.createdAt;
      final y = now.subtract(const Duration(days: 1));
      return d.year == y.year && d.month == y.month && d.day == y.day;
    }).toList();

    final Map<String, List<NotificationEntity>> groupedByDate = {};
    for (final n in widget.notifications) {
      final d = n.createdAt;
      final dateKey = DateFormat('yyyy-MM-dd').format(d);

      if (today.contains(n) || yesterday.contains(n)) continue;

      groupedByDate.putIfAbsent(dateKey, () => []).add(n);
    }
    final sortedKeys = groupedByDate.keys.toList()
      ..sort((a, b) => b.compareTo(a));

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (today.isNotEmpty) ...[
            _buildSectionTitle('Today'),
            _buildNotificationsList(today),
          ],
          if (yesterday.isNotEmpty) ...[
            _buildSectionTitle('Yesterday'),
            _buildNotificationsList(yesterday),
          ],
          for (final key in sortedKeys) ...[
            _buildSectionTitle(_formatReadableDate(key)),
            _buildNotificationsList(groupedByDate[key]!),
          ],
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 3.0, horizontal: 16.0),
    child: Text(
      title,
      style: AppTextStyles.montserratButton.copyWith(
        color: AppColours.primarycolor,
      ),
    ),
  );

  Widget _buildNotificationsList(List<NotificationEntity> list) =>
      ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: list.length,
        itemBuilder: (_, index) => GestureDetector(
          onTap: () {
            if (list[index].isRead == false) {
              _cubit.markNotificationAsread(list[index].id);
              setState(() {
                clicked = true;
              });
            }
          },
          child: NotificationCard(notification: list[index], clicked: clicked),
        ),
      );

  String _formatReadableDate(String dateKey) {
    final date = DateTime.parse(dateKey);
    return DateFormat('EEEE, dd MMM yyyy').format(date);
  }
}

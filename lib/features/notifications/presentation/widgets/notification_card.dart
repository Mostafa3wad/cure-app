import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/features/notifications/domain/entities/notification_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationCard extends StatelessWidget {
  const NotificationCard({super.key, required this.notification, this.clicked});
  final NotificationEntity notification;
  final bool? clicked;

  static const List<String> typrs = [
    'Booking',
    'Chating',
    'Review',
    'Payment',
    'Refund',
    'Admin',
    'Dispute',
    'General',
    'System',
    'RoleAssignment',
    'Security',
  ];

  @override
  Widget build(BuildContext context) {
    return ListTile(
      tileColor: clicked == null
          ? notification.isRead
                ? AppColours.naturalcolor[50]
                : null
          : AppColours.naturalcolor[50],
      leading: CircleAvatar(
        radius: 33.w,
        backgroundColor: _getBackgroundColor(notification),
        child: Icon(
          _getIconData(notification),
          color: _getBackgroundColor(notification).withValues(alpha: 1.0),
        ),
      ),
      title: Text(
        _getTitleText(notification),
        style: AppTextStyles.georgiaButton,
      ),
      subtitle: Text(notification.content),
      trailing: Transform.translate(
        offset: Offset(0, -20.h),
        child: Text(_timeAgo(notification.createdAt)),
      ),
    );
  }

  /// Returns background color based on type
  Color _getBackgroundColor(NotificationEntity notification) {
    switch (notification.types) {
      case 0:
        return AppColours.primarycolor.withValues(alpha: .1);
      case 1:
        return AppColours.successcolor.withValues(alpha: .1);
      case 2:
        return AppColours.warningcolor.withValues(alpha: .1);
      case 3:
        return AppColours.successcolor.withValues(alpha: .1);
      case 4:
        return AppColours.successcolor.withValues(alpha: .1);
      case 5:
        return AppColours.textcolor.withValues(alpha: .1);
      case 6:
        return AppColours.errorcolor.withValues(alpha: .1);
      case 7:
        return AppColours.warningcolor.withValues(alpha: .1);
      case 8:
        return AppColours.naturalcolor.withValues(alpha: .1);
      case 9:
        return AppColours.naturalcolor.withValues(alpha: .1);
      case 10:
        return AppColours.primarycolor.withValues(alpha: .1);
      default:
        return AppColours.naturalcolor.withValues(alpha: .1);
    }
  }

  /// Returns icon data based on type
  IconData _getIconData(NotificationEntity notification) {
    switch (notification.types) {
      case 0:
        return Icons.book_outlined;
      case 1:
        return Icons.chat_outlined;
      case 2:
        return Icons.star_outlined;
      case 3:
        return Icons.payment_outlined;
      case 4:
        return Icons.payment_outlined;
      case 5:
        return Icons.admin_panel_settings_outlined;
      case 6:
        return Icons.dangerous_outlined;
      case 7:
        return Icons.notifications;
      case 8:
        return Icons.settings;
      case 9:
        return Icons.manage_accounts;
      case 10:
        return Icons.security;
      default:
        return Icons.notifications;
    }
  }

  /// Returns title text based on type
  String _getTitleText(NotificationEntity notification) {
    switch (notification.types) {
      case 0:
        return typrs[0];
      case 1:
        return typrs[1];
      case 2:
        return typrs[2];
      case 3:
        return typrs[3];
      case 4:
        return typrs[4];
      case 5:
        return typrs[5];
      case 6:
        return typrs[6];
      case 7:
        return typrs[7];
      case 8:
        return typrs[8];
      case 9:
        return typrs[9];
      case 10:
        return typrs[10];
      default:
        return 'Notification';
    }
  }

  String _timeAgo(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inSeconds < 60) {
      return '${diff.inSeconds}s ago';
    } else if (diff.inMinutes < 60) {
      return '${diff.inMinutes}m ago';
    } else if (diff.inHours < 24) {
      return '${diff.inHours}h ago';
    } else if (diff.inDays < 7) {
      return '${diff.inDays}d ago';
    } else if (diff.inDays < 30) {
      final weeks = (diff.inDays / 7).floor();
      return '${weeks}w ago';
    } else if (diff.inDays < 365) {
      final months = (diff.inDays / 30).floor();
      return '${months}mo ago';
    } else {
      final years = (diff.inDays / 365).floor();
      return '${years}y ago';
    }
  }
}

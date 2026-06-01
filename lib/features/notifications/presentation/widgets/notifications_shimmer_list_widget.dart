import 'package:cure_app/features/notifications/presentation/widgets/notifications_shimmer_card_widget.dart';
import 'package:flutter/material.dart';

class NotificationsShimmerListWidget extends StatelessWidget {
  const NotificationsShimmerListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(
        16,
        0,
        16,
        MediaQuery.of(context).padding.bottom + 16,
      ),
      sliver: SliverList.separated(
        separatorBuilder: (context, index) => const SizedBox(height: 16),
        itemCount: 10,
        itemBuilder: (context, index) {
          return const NotificationsShimmerCardWidget();
        },
      ),
    );
  }
}

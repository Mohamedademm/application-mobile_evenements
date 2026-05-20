import 'package:flutter/material.dart';

import '../../models/mock_models.dart';

class NotificationItem extends StatelessWidget {
  final AppNotification notification;
  final VoidCallback? onDismissed;

  const NotificationItem({
    super.key,
    required this.notification,
    this.onDismissed,
  });

  @override
  Widget build(BuildContext context) {
    final tile = Card(
      color: notification.isRead
          ? null
          : Theme.of(context).colorScheme.primary.withValues(alpha: 0.06),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor:
              Theme.of(context).colorScheme.primary.withValues(alpha: 0.12),
          child: Icon(notification.icon,
              color: Theme.of(context).colorScheme.primary),
        ),
        title: Text(notification.title),
        subtitle: Text('${notification.body}\n${notification.timeLabel}'),
        isThreeLine: true,
        trailing: notification.isRead
            ? null
            : Container(
                width: 9,
                height: 9,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  shape: BoxShape.circle,
                ),
              ),
      ),
    );

    return Dismissible(
      key: ValueKey(notification.id),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        color: Theme.of(context).colorScheme.primary,
        child: const Icon(Icons.done_all_rounded, color: Colors.white),
      ),
      onDismissed: (_) => onDismissed?.call(),
      child: tile,
    );
  }
}

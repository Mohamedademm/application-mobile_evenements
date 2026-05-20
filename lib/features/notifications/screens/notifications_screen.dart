import 'package:flutter/material.dart';

import '../../../shared/models/mock_models.dart';
import '../../../shared/widgets/notifications/notification_item.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late List<AppNotification> _notifications;

  @override
  void initState() {
    super.initState();
    _notifications = List.of(MockData.notifications);
  }

  void _markAllRead() {
    setState(() {
      _notifications = _notifications
          .map(
            (item) => AppNotification(
              id: item.id,
              title: item.title,
              body: item.body,
              timeLabel: item.timeLabel,
              icon: item.icon,
              isRead: true,
            ),
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          TextButton(
            onPressed: _markAllRead,
            child: const Text('Tout lire'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          Text('Aujourd hui', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 10),
          ..._notifications.take(2).map(
                (notification) => NotificationItem(
                  notification: notification,
                  onDismissed: () => setState(
                    () => _notifications
                        .removeWhere((item) => item.id == notification.id),
                  ),
                ),
              ),
          const SizedBox(height: 18),
          Text('Cette semaine', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 10),
          ..._notifications.skip(2).map(
                (notification) => NotificationItem(
                  notification: notification,
                  onDismissed: () => setState(
                    () => _notifications
                        .removeWhere((item) => item.id == notification.id),
                  ),
                ),
              ),
        ],
      ),
    );
  }
}

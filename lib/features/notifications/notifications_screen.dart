import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  // Notifications that still show the unread dot.
  late final Set<AppNotification> _unread = {...notifications};

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Notifications',
      trailing: HeaderAction('Mark all as read', onTap: () => setState(_unread.clear)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          for (final group in notificationGroups) ..._buildGroup(group),
        ],
      ),
    );
  }

  List<Widget> _buildGroup(String group) {
    final items = notifications.where((n) => n.group == group).toList();
    if (items.isEmpty) return const [];
    return [
      SectionTitle(group),
      const SizedBox(height: 16),
      for (var i = 0; i < items.length; i++) ...[
        _NotificationRow(
          notification: items[i],
          unread: _unread.contains(items[i]),
          onTap: () => setState(() => _unread.remove(items[i])),
        ),
        if (i < items.length - 1) const Divider(height: 32),
      ],
      const SizedBox(height: 32),
    ];
  }
}

class _NotificationRow extends StatelessWidget {
  const _NotificationRow({required this.notification, required this.unread, required this.onTap});

  final AppNotification notification;
  final bool unread;
  final VoidCallback onTap; // tapping a notification marks it as read

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
      children: [
        Icon(notification.icon, size: 24, color: AppColors.primary),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(child: Text(notification.title, style: AppText.sans(14, weight: FontWeight.w600))),
                  if (unread)
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.primary),
                    ),
                ],
              ),
              const SizedBox(height: 6),
              Text(notification.message, style: AppText.sans(13, color: context.colors.textSecondary)),
              const SizedBox(height: 8),
              Text(notification.time, style: AppText.sans(11, color: context.colors.textMuted)),
            ],
          ),
        ),
      ],
    ),
    );
  }
}

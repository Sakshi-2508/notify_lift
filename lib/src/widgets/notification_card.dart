import 'package:flutter/material.dart';

import '../models/notification_model.dart';
import '../utils/notification_theme.dart';

/// A reusable animated-notification card UI.
///
/// Animation will be handled by the notification controller.
class NotificationCard extends StatelessWidget {
  const NotificationCard({
    super.key,
    required this.notification,
    this.onDismiss,
  });

  final NotifyLiftNotification notification;
  final VoidCallback? onDismiss;

  @override
  Widget build(BuildContext context) {
    final theme = NotificationTheme.of(notification.type);

    return Material(
      color: Colors.transparent,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        decoration: BoxDecoration(
          color: theme.backgroundColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: theme.foregroundColor.withValues(alpha: 0.12),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Notification icon
            Icon(
              theme.icon,
              color: theme.foregroundColor,
              size: 28,
            ),

            const SizedBox(width: 12),

            // Notification title and message
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (notification.title != null) ...[
                    Text(
                      notification.title!,
                      style: TextStyle(
                        color: theme.foregroundColor,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                  ],
                  Text(
                    notification.message,
                    style: TextStyle(
                      color: theme.foregroundColor,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),

            // Dismiss button
            if (notification.dismissible && onDismiss != null) ...[
              const SizedBox(width: 8),
              IconButton(
                onPressed: onDismiss,
                icon: Icon(
                  Icons.close_rounded,
                  color: theme.foregroundColor,
                  size: 19,
                ),
                visualDensity: VisualDensity.compact,
                tooltip: 'Dismiss notification',
              ),
            ],
          ],
        ),
      ),
    );
  }
}

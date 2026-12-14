
import 'package:flutter/material.dart';

import '../models/notification_type.dart';

/// Defines the visual properties of notification types.
class NotificationTheme {
  const NotificationTheme({
    required this.backgroundColor,
    required this.foregroundColor,
    required this.icon,
  });

  final Color backgroundColor;
  final Color foregroundColor;
  final IconData icon;

  /// Returns the theme for a notification type.
  static NotificationTheme of(NotificationType type) {
    switch (type) {
      case NotificationType.success:
        return const NotificationTheme(
          backgroundColor: Color(0xFFE9F8EF),
          foregroundColor: Color(0xFF16864A),
          icon: Icons.check_circle_rounded,
        );

      case NotificationType.error:
        return const NotificationTheme(
          backgroundColor: Color(0xFFFCEBEC),
          foregroundColor: Color(0xFFD93642),
          icon: Icons.cancel_rounded,
        );

      case NotificationType.warning:
        return const NotificationTheme(
          backgroundColor: Color(0xFFFFF5DF),
          foregroundColor: Color(0xFFCA8513),
          icon: Icons.warning_rounded,
        );

      case NotificationType.info:
        return const NotificationTheme(
          backgroundColor: Color(0xFFEAF2FF),
          foregroundColor: Color(0xFF3478D4),
          icon: Icons.info_rounded,
        );
    }
  }
}

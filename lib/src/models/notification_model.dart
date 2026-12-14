
import 'notification_type.dart';

/// Stores all the information required for a notification.
class NotifyLiftNotification {
  /// Creates a customizable notification.
  const NotifyLiftNotification({
    required this.message,
    required this.type,
    this.title,
    this.duration = const Duration(seconds: 3),
    this.dismissible = true,
  })  : assert(message != ''),
        assert(duration > Duration.zero);

  /// Creates a success notification.
  const NotifyLiftNotification.success({
    required String message,
    String? title,
    Duration duration = const Duration(seconds: 3),
    bool dismissible = true,
  }) : this(
          message: message,
          title: title,
          type: NotificationType.success,
          duration: duration,
          dismissible: dismissible,
        );

  /// Creates an error notification.
  const NotifyLiftNotification.error({
    required String message,
    String? title,
    Duration duration = const Duration(seconds: 3),
    bool dismissible = true,
  }) : this(
          message: message,
          title: title,
          type: NotificationType.error,
          duration: duration,
          dismissible: dismissible,
        );

  /// Creates a warning notification.
  const NotifyLiftNotification.warning({
    required String message,
    String? title,
    Duration duration = const Duration(seconds: 3),
    bool dismissible = true,
  }) : this(
          message: message,
          title: title,
          type: NotificationType.warning,
          duration: duration,
          dismissible: dismissible,
        );

  /// Creates an information notification.
  const NotifyLiftNotification.info({
    required String message,
    String? title,
    Duration duration = const Duration(seconds: 3),
    bool dismissible = true,
  }) : this(
          message: message,
          title: title,
          type: NotificationType.info,
          duration: duration,
          dismissible: dismissible,
        );

  /// The notification message.
  final String message;

  /// Optional notification title.
  final String? title;

  /// The notification style.
  final NotificationType type;

  /// How long the notification remains visible.
  final Duration duration;

  /// Whether the user can manually dismiss it.
  final bool dismissible;
}

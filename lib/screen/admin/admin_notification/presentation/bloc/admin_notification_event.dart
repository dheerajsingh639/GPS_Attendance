part of 'admin_notification_bloc.dart';

sealed class AdminNotificationEvent {}

final class AdminNotificationCheckEvent extends AdminNotificationEvent {}

final class AdminNotificationGetAllNotificationEvent
    extends AdminNotificationEvent {}

final class AdminNotificationAddNotificationEvent
    extends AdminNotificationEvent {
  final AdminNotificationModel message;

  AdminNotificationAddNotificationEvent({required this.message});
}

final class AdminNotificationUpdateNotificationEvent
    extends AdminNotificationEvent {
  final AdminNotificationModel message;

  AdminNotificationUpdateNotificationEvent({required this.message});
}

final class AdminNotificationDeleteAllNotificationEvent
    extends AdminNotificationEvent {}

final class AdminNotificationAddBGNotificationEvent
    extends AdminNotificationEvent {
  final data;
  AdminNotificationAddBGNotificationEvent({required this.data});
}

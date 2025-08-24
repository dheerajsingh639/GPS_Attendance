part of 'admin_notification_bloc.dart';

sealed class AdminNotificationState {}

final class AdminNotificationInitialState extends AdminNotificationState {}

final class AdminNotificationAddedNotificationState
    extends AdminNotificationState {}

final class AdminNotificationGotAllNotificationState
    extends AdminNotificationState {}

final class AdminNotificationUpdatedNotificationState
    extends AdminNotificationState {}

final class AdminNotificationDeletedAllNotificationState
    extends AdminNotificationState {}

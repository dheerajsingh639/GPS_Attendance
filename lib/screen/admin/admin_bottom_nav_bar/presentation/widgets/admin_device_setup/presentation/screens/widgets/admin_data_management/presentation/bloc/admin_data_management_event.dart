part of 'admin_data_management_bloc.dart';

sealed class AdminDataManagementEvent {}

final class AdminDataManagementDeviceSelectedEvent
    extends AdminDataManagementEvent {
  final dynamic data;

  AdminDataManagementDeviceSelectedEvent({required this.data});
}

final class AdminDataManagementConnectClickedEvent
    extends AdminDataManagementEvent {}

final class AdminDataManagementClearAllEvent extends AdminDataManagementEvent {}

final class AdminDataManagementOpenGateEvent extends AdminDataManagementEvent {}

final class AdminDataManagementDatePickedEvent
    extends AdminDataManagementEvent {
  final DateTime date;
  final int index;

  AdminDataManagementDatePickedEvent({required this.date, required this.index});
}

final class AdminDataManagementDownloadDataClickedEvent
    extends AdminDataManagementEvent {}

final class AdminDataManagementProcessDataClickedEvent
    extends AdminDataManagementEvent {}

part of 'admin_access_control_report_bloc.dart';

@immutable
sealed class AdminAccessControlReportEvent {}

final class AdminAccessControlReportGetAllEmployeesEvent
    extends AdminAccessControlReportEvent {}

final class AdminAccessControlReportSearchEvent
    extends AdminAccessControlReportEvent {}

final class AdminAccessControlReportEditClickedEvent
    extends AdminAccessControlReportEvent {
  final dynamic employee;

  AdminAccessControlReportEditClickedEvent({required this.employee});
}

final class AdminAccessControlReportDeviceSelectedEvent
    extends AdminAccessControlReportEvent {
  final dynamic device;

  AdminAccessControlReportDeviceSelectedEvent({required this.device});
}

final class AdminAccessControlReportPassDeviceEvent
    extends AdminAccessControlReportEvent {
  final List<dynamic> devices;

  AdminAccessControlReportPassDeviceEvent({required this.devices});
}

final class AdminAccessControlSaveClickedEvent
    extends AdminAccessControlReportEvent {}

final class AdminAccessControlConnectClickedEvent
    extends AdminAccessControlReportEvent {}

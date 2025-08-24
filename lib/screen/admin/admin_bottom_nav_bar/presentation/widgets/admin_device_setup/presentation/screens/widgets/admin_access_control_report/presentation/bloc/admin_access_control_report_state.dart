part of 'admin_access_control_report_bloc.dart';

@immutable
sealed class AdminAccessControlReportState {}

final class AdminAccessControlReportInitialState
    extends AdminAccessControlReportState {}

final class AdminAccessControlReportGettingAllEmployeesState
    extends AdminAccessControlReportState {}

final class AdminAccessControlReportSearchState
    extends AdminAccessControlReportState {}

final class AdminAccessControlReportGotEmployeeErrorState
    extends AdminAccessControlReportState {
  final String msg;

  AdminAccessControlReportGotEmployeeErrorState({required this.msg});
}

final class AdminAccessControlReportGotEmployeeSuccessState
    extends AdminAccessControlReportState {}

final class AdminAccessControlReportDeviceConnectingState
    extends AdminAccessControlReportState {}

final class AdminAccessControlReportDeviceConnectErrorState
    extends AdminAccessControlReportState {
  final String msg;

  AdminAccessControlReportDeviceConnectErrorState({required this.msg});
}

final class AdminAccessControlReportDeviceConnectSuccessState
    extends AdminAccessControlReportState {
  final String msg = "Device Connected Successfully";
}

final class AdminAccessControlSavingState
    extends AdminAccessControlReportState {}

final class AdminAccessControlSaveErrorState
    extends AdminAccessControlReportState {
  final String msg;

  AdminAccessControlSaveErrorState({required this.msg});
}

final class AdminAccessControlSaveSuccessState
    extends AdminAccessControlReportState {
  final String msg = "Saved Successfully";
}

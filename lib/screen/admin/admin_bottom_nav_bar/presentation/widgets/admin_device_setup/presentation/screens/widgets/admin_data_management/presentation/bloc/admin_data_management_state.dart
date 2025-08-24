part of 'admin_data_management_bloc.dart';

sealed class AdminDataManagementState {}

final class AdminDataManagementInitialState extends AdminDataManagementState {}

final class AdminDataManagementConnectingState
    extends AdminDataManagementState {}

final class AdminDataManagementDeviceNotSelectedState
    extends AdminDataManagementState {
  final String msg;

  AdminDataManagementDeviceNotSelectedState({required this.msg});
}

final class AdminDataManagementDeviceConnectErrorState
    extends AdminDataManagementState {
  final String msg;

  AdminDataManagementDeviceConnectErrorState({required this.msg});
}

final class AdminDataManagementDeviceConnectSuccessState
    extends AdminDataManagementState {}

final class AdminDataManagementOpeningGateState
    extends AdminDataManagementState {}

final class AdminDataManagementOpenGateErrorState
    extends AdminDataManagementState {
  final String msg;

  AdminDataManagementOpenGateErrorState({required this.msg});
}

final class AdminDataManagementOpenGateSuccessState
    extends AdminDataManagementState {
  final String msg = "Open Gate Succesfully ";
}

final class AdminDataManagementDateChangedState
    extends AdminDataManagementState {}

final class AdminDataManagementDateErrorState extends AdminDataManagementState {
  final String msg;

  AdminDataManagementDateErrorState({required this.msg});
}

final class AdminDataManagementDownloadingDataState
    extends AdminDataManagementState {}

final class AdminDataManagementDownloadDataErrorState
    extends AdminDataManagementState {
  final String msg;

  AdminDataManagementDownloadDataErrorState({required this.msg});
}

final class AdminDataManagementDownloadDataSuccessState
    extends AdminDataManagementState {
  final String msg = "Download Data Succesfully ";
}

final class AdminDataManagementProcessingDataState
    extends AdminDataManagementState {}

final class AdminDataManagementProcessingDataErrorState
    extends AdminDataManagementState {
  final String msg;

  AdminDataManagementProcessingDataErrorState({required this.msg});
}

final class AdminDataManagementProcessingDataSuccessState
    extends AdminDataManagementState {
  final String msg;

  AdminDataManagementProcessingDataSuccessState({required this.msg});
}

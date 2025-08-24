part of 'admin_device_control_bloc.dart';

@immutable
sealed class AdminDeviceControlState {}

final class AdminDeviceControlInitialState extends AdminDeviceControlState {}

final class AdminDeviceControlDeviceSelectedState
    extends AdminDeviceControlState {}

final class AdminDeviceControlDeviceNotSelectedState
    extends AdminDeviceControlState {
  // final String msg;

  // AdminDeviceControlDeviceNotSelectedState({required this.msg});
}

final class AdminDeviceControlDeviceConnectingState
    extends AdminDeviceControlState {}

final class AdminDeviceControlDeviceConnectingErrorState
    extends AdminDeviceControlState {
  // final String msg;

  // AdminDeviceControlDeviceConnectingErrorState({required this.msg});
}

final class AdminDeviceControlDeviceConnectingSuccessState
    extends AdminDeviceControlState {
  // final String msg;

  // AdminDeviceControlDeviceConnectingSuccessState({required this.msg});
}

final class AdminDeviceControlGettingUserState
    extends AdminDeviceControlState {}

final class AdminDeviceControlGotUserErrorState
    extends AdminDeviceControlState {
  // final String msg;

  // AdminDeviceControlGotUserErrorState({required this.msg});
}

final class AdminDeviceControlGotUserSuccessState
    extends AdminDeviceControlState {
  // final String msg;

  // AdminDeviceControlGotUserSuccessState({required this.msg});
}

final class AdminDeviceControlPassDeviceListState
    extends AdminDeviceControlState {}

final class AdminDeviceControlDeviceSelectedForLoadDbState
    extends AdminDeviceControlState {}

final class AdminDeviceControlMenuClickedState
    extends AdminDeviceControlState {}

final class AdminDeviceControlMenuClickedErrorState
    extends AdminDeviceControlState {
  // final String msg;

  // AdminDeviceControlMenuClickedErrorState({required this.msg});
}

final class AdminDeviceControlGettingMenuItemState
    extends AdminDeviceControlState {}

final class AdminDeviceControlGotMenuItemState
    extends AdminDeviceControlState {}

final class AdminDeviceControlDbDownloadedState
    extends AdminDeviceControlState {
  // final String msg;

  // AdminDeviceControlDbDownloadedState({required this.msg});
}

final class AdminDeviceControlCheckBoxChangedState
    extends AdminDeviceControlState {}

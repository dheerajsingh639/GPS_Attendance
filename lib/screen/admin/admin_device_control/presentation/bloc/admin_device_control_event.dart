part of 'admin_device_control_bloc.dart';

@immutable
sealed class AdminDeviceControlEvent {}

final class AdminDeviceControlDeviceSelectedEvent
    extends AdminDeviceControlEvent {
  final dynamic data;

  AdminDeviceControlDeviceSelectedEvent({required this.data});
}

final class AdminDeviceControlConnectClickedEvent
    extends AdminDeviceControlEvent {}

final class AdminDeviceControlGetUserClickedEvent
    extends AdminDeviceControlEvent {}

final class AdminDeviceControlPassDeviceListEvent
    extends AdminDeviceControlEvent {
  final List<dynamic> deviceList;

  AdminDeviceControlPassDeviceListEvent({required this.deviceList});
}

final class AdminDeviceControlDeviceSelectedForLoadDbEvent
    extends AdminDeviceControlEvent {
  final List<dynamic> selectedDevice;

  AdminDeviceControlDeviceSelectedForLoadDbEvent(
      {required this.selectedDevice});
}

final class AdminDeviceControlUserChangedEvent
    extends AdminDeviceControlEvent {}

final class AdminDeviceControlMenuItemClickedEvent
    extends AdminDeviceControlEvent {
  final int index;

  AdminDeviceControlMenuItemClickedEvent({required this.index});
}

final class AdminDeviceControlCheckBoxClickedEvent
    extends AdminDeviceControlEvent {
  final int index;

  AdminDeviceControlCheckBoxClickedEvent({required this.index});
}

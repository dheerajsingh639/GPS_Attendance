part of 'admin_remote_enroll_bloc.dart';

sealed class AdminRemoteEnrollEvent {}

// final class AdminRemoteEnrollGetAllDeviceEvent
final class AdminRemoteEnrollSelectDeviceEvent extends AdminRemoteEnrollEvent {
  final dynamic data;

  AdminRemoteEnrollSelectDeviceEvent({required this.data});
}

final class AdminRemoteEnrollConnectClickedEvent
    extends AdminRemoteEnrollEvent {}

final class AdminRemoteEnrollClearAllEvent extends AdminRemoteEnrollEvent {}

final class AdminRemoteEnrollCommandClickedEvent
    extends AdminRemoteEnrollEvent {}

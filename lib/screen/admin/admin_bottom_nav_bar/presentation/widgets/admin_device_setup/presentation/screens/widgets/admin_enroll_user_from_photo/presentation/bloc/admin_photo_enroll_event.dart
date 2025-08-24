part of 'admin_photo_enroll_bloc.dart';

sealed class AdminPhotoEnrollEvent {}

final class AdminPhotoEnrollGetAllDeviceEvent extends AdminPhotoEnrollEvent {}

final class AdminPhotoEnrollClearAllEvent extends AdminPhotoEnrollEvent {}

final class AdminPhotoEnrollDeviceSelectedEvent extends AdminPhotoEnrollEvent {
  final dynamic data;
  AdminPhotoEnrollDeviceSelectedEvent({required this.data});
}

final class AdminPhotoEnrollConnectClickedEvent extends AdminPhotoEnrollEvent {}

final class AdminPhotoEnrollPhotoClickedEvent extends AdminPhotoEnrollEvent {}

final class AdminPhotoEnrollProcessDataClickedEvent
    extends AdminPhotoEnrollEvent {}

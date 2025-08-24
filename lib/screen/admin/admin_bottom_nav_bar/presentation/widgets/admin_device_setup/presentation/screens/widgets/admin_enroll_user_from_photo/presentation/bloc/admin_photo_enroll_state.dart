part of 'admin_photo_enroll_bloc.dart';

sealed class AdminPhotoEnrollState {}

final class AdminPhotEnrollInitialState extends AdminPhotoEnrollState {}

final class AdminPhotoEnrollGotAllDeviceState extends AdminPhotoEnrollState {}

final class AdminPhotoEnrollGotAllDeviceErrorState
    extends AdminPhotoEnrollState {
  final String msg;

  AdminPhotoEnrollGotAllDeviceErrorState({required this.msg});
}

final class AdminPhotoEnrollClearAllState extends AdminPhotoEnrollState {}

final class AdminPhotoEnrollDeviceNotSelectedErrorState
    extends AdminPhotoEnrollState {
  final String msg;

  AdminPhotoEnrollDeviceNotSelectedErrorState({required this.msg});
}

final class AdminPhotoEnrollConnectingState extends AdminPhotoEnrollState {}

final class AdminPhotoEnrollConnectedState extends AdminPhotoEnrollState {}

final class AdminPhotoEnrollConnectedErrorState extends AdminPhotoEnrollState {
  final String msg;

  AdminPhotoEnrollConnectedErrorState({required this.msg});
}

final class AdminPhotoEnrollPhotoSelectedState extends AdminPhotoEnrollState {}

final class AdminPhotoEnrollFieldErrorState extends AdminPhotoEnrollState {
  final String msg;

  AdminPhotoEnrollFieldErrorState({required this.msg});
}

final class AdminPhotoEnrollProcessingDataState extends AdminPhotoEnrollState {}

final class AdminPhotoEnrollPhotoEnrollErrorState
    extends AdminPhotoEnrollState {
  final String msg;

  AdminPhotoEnrollPhotoEnrollErrorState({required this.msg});
}

final class AdminPhotoEnrollPhotoEnrollSuccessState
    extends AdminPhotoEnrollState {
  final String msg = "Enroll User From Photo";
}

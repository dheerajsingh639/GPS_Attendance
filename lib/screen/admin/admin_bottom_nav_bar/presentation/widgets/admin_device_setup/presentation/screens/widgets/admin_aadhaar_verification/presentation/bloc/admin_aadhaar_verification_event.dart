part of 'admin_aadhaar_verification_bloc.dart';

@immutable
sealed class AdminAadhaarVerificationEvent {}

final class AdminAadhaarVerificationClearAllEvent
    extends AdminAadhaarVerificationEvent {}

final class AdminAadhaarVerificationDevicePassingEvent
    extends AdminAadhaarVerificationEvent {
  final List<dynamic> deviceList;

  AdminAadhaarVerificationDevicePassingEvent({required this.deviceList});
}

final class AdminAadhaarVerificationSendOtpClickedEvent
    extends AdminAadhaarVerificationEvent {}

final class AdminAadhaarVerificationOtpShowClickedEvent
    extends AdminAadhaarVerificationEvent {}

final class AdminAadhaarVerificationVerifyOtpClickedEvent
    extends AdminAadhaarVerificationEvent {}

final class AdminAadhaarVerificationImagePickClickedEvent
    extends AdminAadhaarVerificationEvent {}

final class AdminAadhaarVerificationFaceMatchClickedEvent
    extends AdminAadhaarVerificationEvent {}

final class AdminAadhaarVerificationDeviceConnectingEvent
    extends AdminAadhaarVerificationEvent {}

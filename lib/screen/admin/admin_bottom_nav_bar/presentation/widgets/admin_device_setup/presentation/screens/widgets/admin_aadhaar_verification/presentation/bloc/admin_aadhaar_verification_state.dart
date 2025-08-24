part of 'admin_aadhaar_verification_bloc.dart';

@immutable
sealed class AdminAadhaarVerificationState {}

final class AdminAadhaarVerificationInitialState
    extends AdminAadhaarVerificationState {}

final class AdminAadhaarVerificationFieldErrorState
    extends AdminAadhaarVerificationState {
  final String msg;

  AdminAadhaarVerificationFieldErrorState({required this.msg});
}

final class AdminAadhaarVerificationSendingOtpState
    extends AdminAadhaarVerificationState {}

final class AdminAadhaarVerificationVerifyingOtpState
    extends AdminAadhaarVerificationState {}

final class AdminAadhaarVerificationOtpSentState
    extends AdminAadhaarVerificationState {
  final String msg;

  AdminAadhaarVerificationOtpSentState({required this.msg});
}

final class AdminAadhaarVerificationOtpSentErrorState
    extends AdminAadhaarVerificationState {
  final String msg;

  AdminAadhaarVerificationOtpSentErrorState({required this.msg});
}

final class AdminAadhaarVerificationOtpVerifiedState
    extends AdminAadhaarVerificationState {
  final String msg;

  AdminAadhaarVerificationOtpVerifiedState({required this.msg});
}

final class AdminAadhaarVerificationOtpVerifyErrorState
    extends AdminAadhaarVerificationState {
  final String msg;

  AdminAadhaarVerificationOtpVerifyErrorState({required this.msg});
}

final class AdminAadhaarVerificationImagePickClickedState
    extends AdminAadhaarVerificationState {}

final class AdminAadhaarVerificationPhotoVerifyingState
    extends AdminAadhaarVerificationState {}

final class AdminAadhaarVerificationPhotoVerifyErrorState
    extends AdminAadhaarVerificationState {
  final String msg;

  AdminAadhaarVerificationPhotoVerifyErrorState({required this.msg});
}

final class AdminAadhaarVerificationPhotoVerifiedState
    extends AdminAadhaarVerificationState {
  final String msg = "Face Matched";
}

final class AdminAadhaarVerificationConnectingDeviceState
    extends AdminAadhaarVerificationState {}

final class AdminAadhaarVerificationConnectDeviceErrorState
    extends AdminAadhaarVerificationState {
  final String msg;

  AdminAadhaarVerificationConnectDeviceErrorState({required this.msg});
}

final class AdminAadhaarVerificationConnectDeviceSuccessState
    extends AdminAadhaarVerificationState {
  final String msg;

  AdminAadhaarVerificationConnectDeviceSuccessState({required this.msg});
}

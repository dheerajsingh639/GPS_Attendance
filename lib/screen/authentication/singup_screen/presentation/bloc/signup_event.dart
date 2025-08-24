part of 'signup_bloc.dart';

@immutable
abstract class SignupEvent {}

class SendOtpEvent extends SignupEvent {
  final String email;
  final String phone;

  SendOtpEvent(this.email, this.phone);
}

class VerifyOtpEvent extends SignupEvent {
  final String email;
  final String phone;
  final String otp;

  VerifyOtpEvent(this.otp, this.email, this.phone);
}

class RegisterUserEvent extends SignupEvent {
  final String companyName;
  final String email;
  final String phone;
  final String corporateId;
  // final String loginName;
  final String userName;
  final String password;

  RegisterUserEvent({
    required this.companyName,
    required this.email,
    required this.phone,
    required this.corporateId,
    // required this.loginName,
    required this.userName,
    required this.password,
  });
}

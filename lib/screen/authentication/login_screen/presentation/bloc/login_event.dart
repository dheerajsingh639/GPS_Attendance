part of 'login_bloc.dart';

@immutable
sealed class LoginEvent {}

class LoginRequested extends LoginEvent {
  final String loginName;
  final String userName;
  final String password;

  LoginRequested(
      {required this.loginName,
      required this.userName,
      required this.password});
}

class EmployeeClikcedForgetPasswordEvent extends LoginEvent {
  final bool isEmail;

  EmployeeClikcedForgetPasswordEvent({required this.isEmail});
}

class EmployeeMobileLoginClikcedEvent extends LoginEvent {
  final String mobile;

  EmployeeMobileLoginClikcedEvent({required this.mobile});
}

class OtherDomainLoginClikcedEvent extends LoginEvent {
  final String domain;
  final String userName;
  final String password;

  OtherDomainLoginClikcedEvent(
      {required this.domain, required this.userName, required this.password});
}

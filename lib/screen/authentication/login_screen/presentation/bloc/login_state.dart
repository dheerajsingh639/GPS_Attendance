part of 'login_bloc.dart';

@immutable
sealed class LoginState {}

final class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginAdminSuccess extends LoginState {
  final String message;

  LoginAdminSuccess(this.message);
}

class LoginEmployeeSuccess extends LoginState {
  final String message;

  LoginEmployeeSuccess(this.message);
}

class LoginFailure extends LoginState {
  final String error;

  LoginFailure(this.error);
}

class EmployeeForgetPasswordSuccessState extends LoginState {}

class EmployeeForgetPasswordErrorState extends LoginState {
  final String msg;

  EmployeeForgetPasswordErrorState({required this.msg});
}

class EmployeeMobileLoginCheckingState extends LoginState {}

class EmployeeMobileLoginSuccessState extends LoginState {
  final String coorperateId;

  EmployeeMobileLoginSuccessState({required this.coorperateId});
}

class EmployeeMobileLoginErrorState extends LoginState {
  final String msg;

  EmployeeMobileLoginErrorState({required this.msg});
}

import 'dart:async';

import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/authentication/login_screen/data/model/employee_forget_password_api_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:biometrics/screen/authentication/login_screen/data/repositories/login_api.dart';
import 'package:bloc/bloc.dart';
part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginInitial()) {

    on<LoginRequested>((event, emit) async {
      print("Bloc: LoginRequested started"); // 🔹Debug print
      emit(LoginLoading());

      try {
        final loginName = event.loginName.trim();
        final userName = event.userName.trim();
        final password = event.password.trim();

        if (loginName.isEmpty || userName.isEmpty || password.isEmpty) {
          emit(LoginFailure('Please enter all fields.'));
          return;
        }

        // API Call
        final loginResult = await LoginApi.login(loginName, userName, password);

        // loginResult format: [isSuccess, userType, employeeName, message]
        final bool isSuccess = loginResult[0];
        final String userType = loginResult[1];
        final String employeeName = loginResult[2];
        final String message = loginResult[3];

        if (isSuccess) {
          final SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setString('loginName', loginName);
          await prefs.setString('userName', userName);
          await prefs.setString('userType', userType);
          await prefs.setString("employeName", employeeName);
          await prefs.setString('password', password);
          await prefs.setBool('isDomain', false);

          AppConstants.employeeLoginName = loginName;
          AppConstants.employeeCode = userName;
          AppConstants.userType = userType;
          AppConstants.employeeName = employeeName;

          print("Employee Name: $employeeName");

          await AppConstants.getEmployeeSharedPreferences();

          if (userType == "Admin") {
            emit(LoginAdminSuccess(message));
          } else {
            emit(LoginEmployeeSuccess(message));
          }
        } else {
          emit(LoginFailure(message));
        }
      } catch (e) {
        String errorMsg;

        if (e is DioError) {
          errorMsg = "Network issue. Please check your internet connection.";
        } else if (e is TimeoutException) {
          errorMsg = "Request timed out. Please try again.";
        } else if (e is FormatException) {
          errorMsg = "Invalid server response. Please contact support.";
        } else if (e is Exception) {
          errorMsg = "Unexpected error occurred.";
        } else {
          errorMsg = "Unknown error. Please contact support.";
        }
        print("Login error: $e");
        emit(LoginFailure(errorMsg));
      }
    });


    on<OtherDomainLoginClikcedEvent>((event, emit) async {
      emit(LoginLoading());
      try {
        const loginName = staticKey;
        final userName = event.userName.trim();
        final domain = event.domain.trim();
        final password = event.password.trim();

        if (domain.isEmpty || userName.isEmpty || password.isEmpty) {
          emit(LoginFailure("Please enter all fields."));
          return;
        }

        final loginResponse =
        await LoginApi.domainLogin(loginName, userName, password, domain);

        final success = loginResponse[0] as bool;
        final userType = loginResponse[1] as String;
        final message = loginResponse[2] as String;

        if (success) {
          final prefs = await SharedPreferences.getInstance();
          prefs.setString('loginName', loginName);
          prefs.setString('userName', userName);
          prefs.setString('userType', userType);
          prefs.setString('password', event.password);
          prefs.setBool('isDomain', true);
          prefs.setString('domain', domain);

          ApiConstants.baseUrl = "$domain/Android_New.asmx";
          await AppConstants.getEmployeeSharedPreferences();

          if (userType == "Admin") {
            emit(LoginAdminSuccess(message));
          } else {
            emit(LoginEmployeeSuccess(message));
          }
        } else {
          emit(LoginFailure(message));
        }
      } catch (e) {
        emit(LoginFailure("An error occurred: $e"));
      }
    });

    on<EmployeeClikcedForgetPasswordEvent>((event, emit) async {
      try {
        EmployeeForgetPasswordApiModel obj = EmployeeForgetPasswordApiModel(
          value: event.isEmail
              ? forgotEmailController.text
              : forgotPhoneController.text,
          mode: event.isEmail ? "1" : "2",
        );

        final result = await LoginApi.forgotPassword(obj);

        if (result == true) {
          forgotEmailController.clear();
          forgotPhoneController.clear();
          emit(EmployeeForgetPasswordSuccessState());
        } else if (result == false) {
          emit(EmployeeForgetPasswordErrorState(
            msg: "Invalid details. Please check your credentials and try again.",
          ));
        } else {
          emit(EmployeeForgetPasswordErrorState(
            msg: result.toString(),
          ));
        }
      } on DioError {
        emit(EmployeeForgetPasswordErrorState(
          msg: "Network issue. Please check your internet connection.",
        ));
      } on TimeoutException {
        emit(EmployeeForgetPasswordErrorState(
          msg: "Request timed out. Please try again.",
        ));
      } on FormatException {
        emit(EmployeeForgetPasswordErrorState(
          msg: "Invalid server response. Please contact support.",
        ));
      } on Exception {
        emit(EmployeeForgetPasswordErrorState(
          msg: "Unexpected error occurred.",
        ));
      } catch (_) {
        emit(EmployeeForgetPasswordErrorState(
          msg: "Unknown error. Please contact support.",
        ));
      }
    });


    on<EmployeeMobileLoginClikcedEvent>((event, emit) async {
      emit(EmployeeMobileLoginCheckingState());
      final result = await LoginApi.mobileLogin(event.mobile);

      if (result.runtimeType == String) {
        emit(EmployeeMobileLoginSuccessState(coorperateId: result));
      } else {
        String errorMsg;

        if (result == 404) {
          errorMsg = "User not found. Please check your mobile number.";
        } else if (result == false) {
          errorMsg = "Something went wrong. Please try again later.";
        } else if (result is DioError) {
          errorMsg = "Network issue. Please turn on your internet.";
        } else if (result is Exception) {
          errorMsg = "Unexpected error occurred";
        } else {
          errorMsg = "Unknown error. Please contact support.";
        }

        emit(EmployeeMobileLoginErrorState(msg: errorMsg));
      }
    });

  }

  //variables related to forgot password//
  TextEditingController forgotPhoneController = TextEditingController();
  TextEditingController forgotEmailController = TextEditingController();
  bool isMobile = true;
}

import 'dart:convert';
import 'dart:io';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_aadhaar_verification/data/repository/admin_aadhar_verification_api.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_enroll_user_from_photo/data/model/admin_photo_enroll_model.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_enroll_user_from_photo/data/repository/admin_photo_enroll_api.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_selfie_liveness/selfie_liveness.dart';
import 'package:meta/meta.dart';
import 'package:path_provider/path_provider.dart';

part 'admin_aadhaar_verification_event.dart';
part 'admin_aadhaar_verification_state.dart';

class AdminAadhaarVerificationBloc
    extends Bloc<AdminAadhaarVerificationEvent, AdminAadhaarVerificationState> {
  AdminAadhaarVerificationBloc()
      : super(AdminAadhaarVerificationInitialState()) {
    on<AdminAadhaarVerificationDevicePassingEvent>(
      (event, emit) {
        deviceList = event.deviceList;
        emit(AdminAadhaarVerificationInitialState());
      },
    );
    on<AdminAadhaarVerificationSendOtpClickedEvent>((event, emit) async {
      clearAll(false);
      if (aadhaarController.text.length != 12) {
        emit(AdminAadhaarVerificationFieldErrorState(
            msg: "Please Enter a Valid Aadhaar Number!!!"));
      } else {
        emit(AdminAadhaarVerificationSendingOtpState());
        final result = await AdminAadharVerificationApi.sendOtp(
            aadhaar: aadhaarController.text.trim());
        if (result.runtimeType == Response<dynamic>) {
          if (result.data["data"]["message"].contains("initiated")) {
            isOtpSent = true;

            response = result;
            emit(AdminAadhaarVerificationOtpSentState(
                msg: result.data["data"]["message"]));
          } else {
            emit(AdminAadhaarVerificationOtpSentErrorState(
                msg: result.data["data"]["message"]));
          }
        } else {
          emit(AdminAadhaarVerificationOtpSentErrorState(
              msg: result.toString()));
        }
      }
    });
    on<AdminAadhaarVerificationOtpShowClickedEvent>(
      (event, emit) {
        isHidden = !isHidden;
        emit(AdminAadhaarVerificationInitialState());
      },
    );
    on<AdminAadhaarVerificationVerifyOtpClickedEvent>(
      (event, emit) async {
        isOtpSuccess = false;
        if (otpController.text.trim().isEmpty) {
          emit(AdminAadhaarVerificationFieldErrorState(
              msg: "Please Enter the OTP!!!"));
        } else {
          emit(AdminAadhaarVerificationVerifyingOtpState());
          final result = await AdminAadharVerificationApi.verifyotp(
              refenrce: response!.data["data"]["referenceId"],
              otp: otpController.text.trim());
          if (result.runtimeType == String) {
            emit(AdminAadhaarVerificationOtpVerifyErrorState(msg: result));
          } else if (result.runtimeType == Response<dynamic>) {
            try {
              if (result.data["data"]["message"].contains("Succeed")) {
                isOtpSuccess = true;
                response = result;
                emit(AdminAadhaarVerificationOtpVerifiedState(
                    msg: result.data["data"]["message"]));
              } else {
                emit(AdminAadhaarVerificationOtpVerifyErrorState(
                    msg: result.data["data"]["message"]));
              }
            } catch (e) {
              if (result.data["data"] != null) {
                emit(AdminAadhaarVerificationOtpVerifyErrorState(
                    msg: result.data["data"]));
              } else if (result.data["message"] != null) {
                emit(AdminAadhaarVerificationOtpVerifyErrorState(
                    msg: result.data["message"]));
              } else {
                emit(AdminAadhaarVerificationOtpVerifyErrorState(
                    msg: e.toString()));
              }
            }
          }
        }
      },
    );
    on<AdminAadhaarVerificationClearAllEvent>(
      (event, emit) {
        clearAll(true);
        emit(AdminAadhaarVerificationInitialState());
      },
    );
    on<AdminAadhaarVerificationImagePickClickedEvent>(
      (event, emit) async {
        // await imagePicker();
        emit(AdminAadhaarVerificationImagePickClickedState());
      },
    );
    on<AdminAadhaarVerificationFaceMatchClickedEvent>(
      (event, emit) async {
        if (imageSelected == "") {
          emit(AdminAadhaarVerificationPhotoVerifyErrorState(
              msg: "Please Upload a Image"));
        } else {
          emit(AdminAadhaarVerificationPhotoVerifyingState());

          final aadharImage = base64Decode(
            response!.data["data"]["photo_link"].toString().substring(23),
          );

          Directory tempDir = await getTemporaryDirectory();
          String tempPath = tempDir.path;

          File file = File('$tempPath/Aadhar_image.png');

          await file.writeAsBytes(aadharImage);
          final image2 = File(imageSelected);

          try {
            final result = await AdminAadharVerificationApi.faceMatch(
                image1: file, image2: image2);
            if (result.data["data"] != null) {
              if (result.data["data"]["isIdentical"] == "true") {
                emit(AdminAadhaarVerificationPhotoVerifiedState());
                add(AdminAadhaarVerificationDeviceConnectingEvent());
              } else {
                emit(AdminAadhaarVerificationPhotoVerifyErrorState(
                    msg: "Face Matching Failed"));
              }
            } else {
              emit(AdminAadhaarVerificationPhotoVerifyErrorState(
                  msg: "Face Matching Failed"));
            }
          } catch (e) {
            emit(AdminAadhaarVerificationPhotoVerifyErrorState(
                msg: e.toString()));
          }
        }
      },
    );
    on<AdminAadhaarVerificationDeviceConnectingEvent>(
      (event, emit) async {
        for (int i = 0; i < deviceList.length; i++) {
          final deviceName = deviceList[i]["MachineType"];
          final obj = AdminPhotoEnrollModel(
            deviceModelNo: deviceName,
            serialNo: deviceList[i]["Device_SerialNo"],
            employeeName: "${response!.data["data"]["name"]}",
            enrollNumber:
                int.parse(aadhaarController.text.trim().substring(0, 8)),
            userPrivilege: "User",
            imageInBase64:
                response!.data["data"]["photo_link"].toString().substring(23),
          );
          try {
            final result = await AdminPhotoEnrollApi.enrollPhotoInDevice(obj);
            if (result.runtimeType == String) {
              emit(AdminAadhaarVerificationConnectDeviceErrorState(
                  msg: "$deviceName - $result"));
            } else {
              emit(AdminAadhaarVerificationConnectDeviceSuccessState(
                  msg: "$deviceName Connected Succesfully"));
            }
          } catch (e) {
            emit(AdminAadhaarVerificationConnectDeviceErrorState(
                msg: e.toString()));
          }
        }
      },
    );
  }

  TextEditingController aadhaarController = TextEditingController();
  TextEditingController otpController = TextEditingController();
  bool isOtpSent = false;
  bool isOtpSuccess = false;
  List<dynamic> deviceList = [];
  Response<dynamic>? response;
  String imageSelected = "";
  bool isHidden = true;

  clearAll(bool isClearAll) {
    if (isClearAll) aadhaarController.clear();
    otpController.clear();
    isOtpSent = false;
    isOtpSuccess = false;
    response = null;
    imageSelected = "";
  }

  // Future<void> imagePicker() async {
  //   final picked =
  //       // await picker.pickImage(source: ImageSource.gallery);
  //       await SelfieLiveness.detectLiveness(
  //           compressQualityandroid: 88,
  //           compressQualityiOS: 88,
  //           poweredBy: "",
  //           assetLogo: "asset/user_image.png");
  //   if (picked.contains("realtime")) {
  //     imageSelected = picked;
  //     add(AdminAadhaarVerificationFaceMatchClickedEvent());
  //   }
  // }
}

// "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",
//307661463849

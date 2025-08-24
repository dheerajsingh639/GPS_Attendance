import 'dart:convert';

import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_enroll_user_from_photo/data/model/admin_photo_enroll_model.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_enroll_user_from_photo/data/repository/admin_photo_enroll_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';

part 'admin_photo_enroll_event.dart';
part 'admin_photo_enroll_state.dart';

class AdminPhotoEnrollBloc
    extends Bloc<AdminPhotoEnrollEvent, AdminPhotoEnrollState> {
  AdminPhotoEnrollBloc() : super(AdminPhotEnrollInitialState()) {
    on<AdminPhotoEnrollGetAllDeviceEvent>((event, emit) async {
      clearAll();
      final result = await AdminPhotoEnrollApi.getAllDevice();
      if (result.runtimeType == String) {
        emit(AdminPhotoEnrollGotAllDeviceErrorState(msg: result));
      } else {
        deviceList = result;
        emit(AdminPhotoEnrollGotAllDeviceState());
      }
    });
    on<AdminPhotoEnrollClearAllEvent>((event, emit) {
      clearAll();
      emit(AdminPhotoEnrollClearAllState());
    });
    on<AdminPhotoEnrollDeviceSelectedEvent>((event, emit) {
      selectedDevice = event.data;
    });
    on<AdminPhotoEnrollConnectClickedEvent>((event, emit) async {
      if (deviceController.text.isEmpty) {
        emit(AdminPhotoEnrollDeviceNotSelectedErrorState(
            msg: "Please Select A Device"));
      } else {
        isSuccess = false;
        emit(AdminPhotoEnrollConnectingState());
        final obj = AdminPhotoEnrollModel(
            deviceModelNo: selectedDevice["MachineType"],
            serialNo: selectedDevice["Device_SerialNo"]);
        final result = await AdminPhotoEnrollApi.connectDevice(obj);
        if (connectDeviceResponse.containsKey(result)) {
          // responseNumber = result;
          status = connectDeviceResponse[result].toString();
          if (status == "Success") {
            isSuccess = true;
            emit(AdminPhotoEnrollConnectedState());
          } else {
            emit(AdminPhotoEnrollConnectedErrorState(msg: status));
          }
        } else {
          emit(AdminPhotoEnrollConnectedErrorState(msg: result));
        }
      }
    });
    on<AdminPhotoEnrollPhotoClickedEvent>(
      (event, emit) async {
        if (isSuccess) {
          await pickImage();
          emit(AdminPhotoEnrollPhotoSelectedState());
        } else {
          emit(AdminPhotoEnrollConnectedErrorState(
              msg: "Device is Not Connected"));
        }
      },
    );
    on<AdminPhotoEnrollProcessDataClickedEvent>((event, emit) async {
      if (isSuccess) {
        final checkfield = checkFields();
        if (checkfield == "Success") {
          emit(AdminPhotoEnrollProcessingDataState());
          final obj = AdminPhotoEnrollModel(
              deviceModelNo: selectedDevice["MachineType"],
              serialNo: selectedDevice["Device_SerialNo"],
              employeeName: userNameController.text.trim(),
              userPrivilege: userTypeController.text,
              enrollNumber: int.parse(userIDController.text.trim()),
              imageInBase64: imageInBase64);
          final result = await AdminPhotoEnrollApi.enrollPhotoInDevice(obj);
          if (result.runtimeType == String) {
            emit(AdminPhotoEnrollPhotoEnrollErrorState(msg: result));
          } else {
            add(AdminPhotoEnrollClearAllEvent());
            emit(AdminPhotoEnrollPhotoEnrollSuccessState());
          }
        } else {
          emit(AdminPhotoEnrollFieldErrorState(msg: checkfield));
        }
      } else {
        emit(AdminPhotoEnrollFieldErrorState(msg: "Device Is Not Connected"));
      }
    });
  }

///////////////////// variable ////////////////////

  List<dynamic> deviceList = [];
  dynamic selectedDevice;
  List<String> userType = [
    "USER",
    "MANAGER",
    "OPERATOR",
    "REGISTER",
  ];
  Map<String, String> connectDeviceResponse = {
    "1": "Success",
    "0": "Connect Failed",
    "-1": "Under Maintainance",
    "-2": "This Model Not Support Hardware Setup",
  };
  String status = "Select Device";
  // String responseNumber = "0";
  String? imageInBase64;
  bool isSuccess = false;
  final TextEditingController deviceController = TextEditingController();
  final TextEditingController userTypeController = TextEditingController();
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController userIDController = TextEditingController();

  ///// functions/////

  Future<String> convertImageToBase64(XFile imageFile) async {
    final originalBytes = await imageFile.readAsBytes();

    final compressedBytes = await FlutterImageCompress.compressWithList(
      originalBytes,
      quality: 50,
      minWidth: 500,
      minHeight: 500,
    );

    return base64Encode(compressedBytes);
  }

  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final pickedFile = await picker.pickImage(
        source: ImageSource.camera, preferredCameraDevice: CameraDevice.front);
    if (pickedFile != null) {
      // Compress the image before uploading
      imageInBase64 = await convertImageToBase64(pickedFile);
      // isImageSelected = true;
    }
  }

  String checkFields() {
    if (userNameController.text.trim().isEmpty) {
      return "Please Enter the User Name ";
    } else if (userIDController.text.trim().isEmpty) {
      return "Please Enter the User ID ";
    } else if (userTypeController.text.trim().isEmpty) {
      return "Please Enter the User Type ";
    } else if (imageInBase64 == null) {
      return "please Select a Image";
    } else {
      return "Success";
    }
  }

  clearAll() {
    status = "Select Device";
    // responseNumber = "0";
    imageInBase64 = null;
    isSuccess = false;
    deviceController.clear();
    userTypeController.clear();
    userNameController.clear();
    userIDController.clear();
  }
}

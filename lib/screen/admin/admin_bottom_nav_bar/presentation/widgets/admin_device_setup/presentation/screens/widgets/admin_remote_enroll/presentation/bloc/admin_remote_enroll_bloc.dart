import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_remote_enroll/data/model/admin_remote_enroll_model.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_remote_enroll/data/repository/admin_remote_enroll_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'admin_remote_enroll_event.dart';
part 'admin_remote_enroll_state.dart';

class AdminRemoteEnrollBloc
    extends Bloc<AdminRemoteEnrollEvent, AdminRemoteEnrollState> {
  AdminRemoteEnrollBloc() : super(AdminRemoteEnrollInitialState()) {
    on<AdminRemoteEnrollSelectDeviceEvent>((event, emit) {
      selectedDevice = event.data;
    });
    on<AdminRemoteEnrollClearAllEvent>((event, emit) {
      clearAll();
      emit(AdminRemoteEnrollClearAllState());
    });
    on<AdminRemoteEnrollConnectClickedEvent>((event, emit) async {
      if (deviceController.text.trim().isEmpty) {
        emit(AdminRemoteEnrollFieldErrorState(msg: "Please Select a Device"));
      } else {
        isSuccess = false;
        emit(AdminRemoteEnrollConnectingState());
        final obj = AdminRemoteEnrollModel(
            deviceModelNo: selectedDevice["MachineType"],
            serialNo: selectedDevice["Device_SerialNo"]);
        final result = await AdminRemoteEnrollApi.connectDevice(obj);
        if (connectDeviceResponse.containsKey(result)) {
          status = connectDeviceResponse[result].toString();
          if (status == "Success") {
            isSuccess = true;
            emit(AdminRemoteEnrollConnectSuccessState());
          } else {
            emit(AdminRemoteEnrollConnectErrorState(msg: status));
          }
        } else {
          emit(AdminRemoteEnrollConnectErrorState(msg: result));
        }
      }
    });
    on<AdminRemoteEnrollCommandClickedEvent>((event, emit) async {
      if (isSuccess) {
        final checkfield = checkFields();
        if (checkfield == "Success") {
          emit(AdminRemoteEnrollRemoteConnectingState());
          final obj = AdminRemoteEnrollModel(
              deviceModelNo: selectedDevice["MachineType"],
              serialNo: selectedDevice["Device_SerialNo"],
              employeeName: userNameController.text.trim(),
              userPrivilege: userTypeController.text,
              enrollNumber: int.parse(userIdController.text.trim()),
              backupNo: backupNo.entries
                  .firstWhere(
                    (element) => element.value == backupNoController.text,
                  )
                  .key);
          final result = await AdminRemoteEnrollApi.remoteConnect(obj);
          if (result.runtimeType == String) {
            emit(AdminRemoteEnrollRemoteConnectErrorState(msg: result));
          } else {
            add(AdminRemoteEnrollClearAllEvent());
            emit(AdminRemoteEnrollRemoteConnectSuccessState());
          }
        } else {
          emit(AdminRemoteEnrollFieldSecondPartErrorState(msg: checkfield));
        }
      } else {
        emit(AdminRemoteEnrollFieldSecondPartErrorState(
            msg: "Device Is Not Connected"));
      }
    });
  }

  dynamic selectedDevice;
  bool isSuccess = false;
  final TextEditingController deviceController = TextEditingController();
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController userIdController = TextEditingController();
  final TextEditingController backupNoController = TextEditingController();
  final TextEditingController userTypeController = TextEditingController();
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
  Map<String, String> backupNo = {
    "1": "Finger-1",
    "2": "Finger-2",
    "3": "Finger-3",
    "4": "Finger-4",
    "5": "Finger-5",
    "6": "Finger-6",
    "7": "Finger-7",
    "8": "Finger-8",
    "9": "Finger-9",
    "11": "Card",
    "12": "Face",
    "21": "QR Code"
  };
  String status = "Select Device";

  //// functions /////

  String checkFields() {
    if (userNameController.text.trim().isEmpty) {
      return "Please Enter the User Name";
    } else if (userIdController.text.trim().isEmpty) {
      return "Please Enter the User ID";
    } else if (backupNoController.text.trim().isEmpty) {
      return "Please Select the Backup No.";
    } else if (userTypeController.text.trim().isEmpty) {
      return "Please Select the User Type";
    } else {
      return "Success";
    }
  }

  clearAll() {
    status = "Select Device";
    isSuccess = false;
    deviceController.clear();
    userNameController.clear();
    userIdController.clear();
    backupNoController.clear();
    userTypeController.clear();
  }
}

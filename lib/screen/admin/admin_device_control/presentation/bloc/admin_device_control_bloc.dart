import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_data_management/data/model/admin_data_management_model.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_data_management/data/repository/admin_data_management_api.dart';
import 'package:biometrics/screen/admin/admin_device_control/data/model/admin_device_control_model.dart';
import 'package:biometrics/screen/admin/admin_device_control/data/repository/admin_device_control_api.dart';
import 'package:bloc/bloc.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'admin_device_control_event.dart';
part 'admin_device_control_state.dart';

class AdminDeviceControlBloc
    extends Bloc<AdminDeviceControlEvent, AdminDeviceControlState> {
  AdminDeviceControlBloc() : super(AdminDeviceControlInitialState()) {
    on<AdminDeviceControlDeviceSelectedEvent>((event, emit) {
      selectedDevice = event.data;
      status = "Select Device";
      isSuccess = false;
      isGotUserList = false;
      selectedDeviceModelNo == "";
      selectedSerailNo == "";
      key.currentState?.clear();
      userList.clear();
      dbUserList = null;
      emit(AdminDeviceControlDeviceSelectedState());
    });
    on<AdminDeviceControlConnectClickedEvent>((event, emit) async {
      if (deviceController.text.isEmpty) {
        alertMessage = "Please Select a Device";
        isAlertSuccess = false;
        emit(AdminDeviceControlDeviceNotSelectedState(
            // msg: "Please Select a Device"
            ));
      } else {
        emit(AdminDeviceControlDeviceConnectingState());
        final obj = AdminDataManagementModel(
            deviceModelNo: selectedDevice["MachineType"],
            serialNo: selectedDevice["Device_SerialNo"]);
        final result = await AdminDataManagementApi.connectDevice(obj);
        isSuccess = false;

        if (connectDeviceResponse.containsKey(result)) {
          status = connectDeviceResponse[result].toString();
          if (status == "Success") {
            isSuccess = true;
            alertMessage = "Device Connected";
            isAlertSuccess = true;
            emit(AdminDeviceControlDeviceConnectingSuccessState(
                // msg: "Device Connected"
                ));
          } else {
            alertMessage = status;
            isAlertSuccess = false;
            emit(AdminDeviceControlDeviceConnectingErrorState(
                // msg: status
                ));
          }
        } else {
          alertMessage = result;
          isAlertSuccess = false;
          emit(AdminDeviceControlDeviceConnectingErrorState(
              // msg: result
              ));
        }
      }
    });
    on<AdminDeviceControlGetUserClickedEvent>((event, emit) async {
      emit(AdminDeviceControlGettingUserState());
      final obj = AdminDeviceControlModel(
          loginName: AppConstants.employeeLoginName,
          userName: AppConstants.employeeCode,
          deviceModelNo: selectedDevice["MachineType"],
          serialNo: selectedDevice["Device_SerialNo"]);
      final result = await AdminDeviceControlApi.getAllUser(obj);
      if (result.runtimeType == String) {
        alertMessage = result;
        isAlertSuccess = false;
        emit(AdminDeviceControlGotUserErrorState(
            // msg: result
            ));
      } else {
        userList = result;
        isGotUserList = true;
        alertMessage = "Users Got Successfully";
        isAlertSuccess = true;
        emit(AdminDeviceControlGotUserSuccessState());
      }
    });
    on<AdminDeviceControlUserChangedEvent>(
      (event, emit) {
        // isDbDownloaded = false;
        // dbUserList == null;
        // dbStatus = "Please Download DB First";
        // key.currentState?.clear();
        emit(AdminDeviceControlInitialState());
      },
    );
    on<AdminDeviceControlPassDeviceListEvent>(
      (event, emit) {
        deviceList = event.deviceList;
        emit(AdminDeviceControlPassDeviceListState());
      },
    );
    on<AdminDeviceControlDeviceSelectedForLoadDbEvent>(
      (event, emit) {
        seletcedDeviceListForMenu = event.selectedDevice;
        getDeviceModel();
        // dbUserList = null;
        // isDbDownloaded = false;
        // isDbLoaded = false;
        emit(AdminDeviceControlDeviceSelectedForLoadDbState());
      },
    );
    on<AdminDeviceControlMenuItemClickedEvent>(
      (event, emit) async {
        int index = event.index;
        if (isDbDownloaded == false && index != 9) {
          alertMessage = "Please Download DB First";
          isAlertSuccess = false;
          emit(AdminDeviceControlMenuClickedErrorState(
              // msg: "Please Download DB First"
              ));
        } else {
          var result;
          if (!isDbDownloaded) {
            if (index == 9) {
              // if (userController.text.isEmpty) {
              //   emit(AdminDeviceControlMenuClickedErrorState(
              //       msg: "Please Select a User"));
              // } else
              // if (selectedDeviceModelNo == "") {
              //   emit(AdminDeviceControlMenuClickedErrorState(
              //       msg: "Please Select a Device"));
              // } else
              {
                emit(AdminDeviceControlGettingMenuItemState());
                final obj = AdminDeviceControlModel(
                  loginName: AppConstants.employeeLoginName,
                  userName: AppConstants.employeeCode,
                  deviceModelNo: selectedDevice["MachineType"],
                );
                result = await AdminDeviceControlApi.loadFromDB(obj);
                if (result.runtimeType == String) {
                  alertMessage = result;
                  isAlertSuccess = false;
                  emit(AdminDeviceControlMenuClickedErrorState(
                      // msg: result
                      ));
                } else {
                  dbUserList = result;
                  isDbDownloaded = true;
                  alertMessage = "DB Downloaded SuccessFully";
                  isAlertSuccess = true;
                  emit(AdminDeviceControlGotMenuItemState());
                }
              }
            }
          } else {
            // if (isDbLoaded) {
            if (index == 0) {
              final userId = getUserList();
              if (selectedDeviceModelNo == "") {
                alertMessage = "Please Select a Device";
                isAlertSuccess = false;
                emit(AdminDeviceControlMenuClickedErrorState(
                    // msg: "Please Select a Device"
                    ));
              } else if (userId == "Please Select A User") {
                alertMessage = userId;
                isAlertSuccess = false;
                emit(AdminDeviceControlMenuClickedErrorState());
              } else {
                emit(AdminDeviceControlGettingMenuItemState());
                final obj = AdminDeviceControlModel(
                    loginName: AppConstants.employeeLoginName,
                    userName: AppConstants.employeeCode,
                    userId: userId,
                    serialNo: selectedSerailNo,
                    deviceModelNo: selectedDeviceModelNo);
                result = await AdminDeviceControlApi.uploadSelectedUsers(obj);
                if (result.runtimeType == String) {
                  alertMessage = result;
                  isAlertSuccess = false;
                  emit(AdminDeviceControlMenuClickedErrorState());
                } else {
                  alertMessage = "Selected Users Uploaded Successfully";
                  isAlertSuccess = true;
                  emit(AdminDeviceControlDbDownloadedState());
                }
              }
            } else if (index == 1) {
              if (!isGotUserList) {
                alertMessage = "Please Get the User List First";
                isAlertSuccess = false;
                emit(AdminDeviceControlMenuClickedErrorState());
              } else if (seletcedDeviceListForMenu.isEmpty) {
                alertMessage = "Please Select a Device";
                isAlertSuccess = false;
                emit(AdminDeviceControlMenuClickedErrorState());
              } else {
                isDownloadingUser = true;
                emit(AdminDeviceControlInitialState());
                for (int i = 0; i < seletcedDeviceListForMenu.length; i++) {
                  final device = getDevice(seletcedDeviceListForMenu[i]);
                  for (int i = 0; i < userList.length; i++) {
                    final obj = AdminDeviceControlModel(
                        loginName: AppConstants.employeeLoginName,
                        userName: AppConstants.employeeCode,
                        deviceModelNo: device["MachineType"],
                        serialNo: device["Device_SerialNo"],
                        userId: userList[i]["user_id"].toString());
                    result = await AdminDeviceControlApi.downloadDb(obj);
                    if (result.runtimeType == String) {
                      alertMessage = result;
                      isAlertSuccess = false;
                      emit(AdminDeviceControlMenuClickedErrorState());
                    } else {
                      alertMessage =
                          "User ${userList[i]["user_id"]} Data Downloaded Successfully from device : ${device["Device_Name"]}";
                      isAlertSuccess = true;
                      emit(AdminDeviceControlDbDownloadedState());
                    }
                  }
                }
                isDownloadingUser = false;
              }
            } else if (index == 2) {
              if (selectedDeviceModelNo == "") {
                alertMessage = "Please Select a Device";
                isAlertSuccess = false;
                emit(AdminDeviceControlMenuClickedErrorState());
              } else {
                emit(AdminDeviceControlGettingMenuItemState());
                final obj = AdminDeviceControlModel(
                    loginName: AppConstants.employeeLoginName,
                    userName: AppConstants.employeeCode,
                    serialNo: selectedSerailNo,
                    deviceModelNo: selectedDeviceModelNo);
                result = await AdminDeviceControlApi.deleteAllUser(obj);
                if (result.runtimeType == String) {
                  alertMessage = result;
                  isAlertSuccess = false;
                  emit(AdminDeviceControlMenuClickedErrorState());
                } else {
                  alertMessage = "User Deleted Successfully";
                  isAlertSuccess = true;
                  emit(AdminDeviceControlDbDownloadedState());
                  // add(AdminDeviceControlMenuItemClickedEvent(index: 9));
                }
              }
            } else if (index == 3) {
              final userId = getUserList();
              if (selectedDeviceModelNo == "") {
                alertMessage = "Please Select a Device";
                isAlertSuccess = false;
                emit(AdminDeviceControlMenuClickedErrorState());
              } else if (userId == "Please Select A User") {
                alertMessage = userId;
                isAlertSuccess = false;
                emit(AdminDeviceControlMenuClickedErrorState());
              } else {
                emit(AdminDeviceControlGettingMenuItemState());
                final obj = AdminDeviceControlModel(
                    loginName: AppConstants.employeeLoginName,
                    userName: AppConstants.employeeCode,
                    userId: userId,
                    serialNo: selectedSerailNo,
                    deviceModelNo: selectedDeviceModelNo);
                result = await AdminDeviceControlApi.deleteFromDb(obj);
                if (result.runtimeType == String) {
                  alertMessage = result;
                  isAlertSuccess = false;
                  emit(AdminDeviceControlMenuClickedErrorState());
                } else {
                  alertMessage = "User Deleted Successfully";
                  isAlertSuccess = true;
                  emit(AdminDeviceControlDbDownloadedState());
                  // add(AdminDeviceControlMenuItemClickedEvent(index: 9));
                }
              }
            } else if (index == 4) {
              final userId = getUserList();
              if (selectedDeviceModelNo == "") {
                alertMessage = "Please Select a Device";
                isAlertSuccess = false;
                emit(AdminDeviceControlMenuClickedErrorState());
              } else if (userId == "Please Select A User") {
                alertMessage = userId;
                isAlertSuccess = false;
                emit(AdminDeviceControlMenuClickedErrorState());
              } else {
                emit(AdminDeviceControlGettingMenuItemState());
                final obj = AdminDeviceControlModel(
                    loginName: AppConstants.employeeLoginName,
                    userName: AppConstants.employeeCode,
                    userId: userId,
                    serialNo: selectedSerailNo,
                    deviceModelNo: selectedDeviceModelNo);
                result = await AdminDeviceControlApi.removeAdmin(obj);
                if (result.runtimeType == String) {
                  alertMessage = result;
                  isAlertSuccess = false;
                  emit(AdminDeviceControlMenuClickedErrorState());
                } else {
                  alertMessage = "Admin Removed Successfully";
                  isAlertSuccess = true;
                  emit(AdminDeviceControlDbDownloadedState());
                }
              }
            } else if (index == 5) {
              final userId = getUserList();
              if (selectedDeviceModelNo == "") {
                alertMessage = "Please Select a Device";
                isAlertSuccess = false;
                emit(AdminDeviceControlMenuClickedErrorState());
              } else if (userId == "Please Select A User") {
                alertMessage = userId;
                isAlertSuccess = false;
                emit(AdminDeviceControlMenuClickedErrorState());
              } else {
                emit(AdminDeviceControlGettingMenuItemState());
                final obj = AdminDeviceControlModel(
                    loginName: AppConstants.employeeLoginName,
                    userName: AppConstants.employeeCode,
                    userId: userId,
                    serialNo: selectedSerailNo,
                    deviceModelNo: selectedDeviceModelNo);
                result = await AdminDeviceControlApi.deleteUser(obj);
                if (result.runtimeType == String) {
                  alertMessage = result;
                  isAlertSuccess = false;
                  emit(AdminDeviceControlMenuClickedErrorState());
                } else {
                  alertMessage = "User Deleted Successfully";
                  isAlertSuccess = true;
                  emit(AdminDeviceControlDbDownloadedState());
                  // add(AdminDeviceControlMenuItemClickedEvent(index: 9));
                }
              }
            } else if (index == 6) {
              final userId = getUserList();
              if (selectedDeviceModelNo == "") {
                alertMessage = "Please Select a Device";
                isAlertSuccess = false;
                emit(AdminDeviceControlMenuClickedErrorState());
              } else if (userId == "Please Select A User") {
                alertMessage = userId;
                isAlertSuccess = false;
                emit(AdminDeviceControlMenuClickedErrorState());
              } else {
                emit(AdminDeviceControlGettingMenuItemState());
                final obj = AdminDeviceControlModel(
                    loginName: AppConstants.employeeLoginName,
                    userName: AppConstants.employeeCode,
                    userId: userId,
                    serialNo: selectedSerailNo,
                    deviceModelNo: selectedDeviceModelNo);
                result = await AdminDeviceControlApi.uploadName(obj);
                if (result.runtimeType == String) {
                  alertMessage = result;
                  isAlertSuccess = false;
                  emit(AdminDeviceControlMenuClickedErrorState());
                } else {
                  alertMessage = "Name Upload Successfully";
                  isAlertSuccess = true;
                  emit(AdminDeviceControlDbDownloadedState());
                }
              }
            } else if (index == 7) {
              if (selectedDeviceModelNo == "") {
                alertMessage = "Please Select a Device";
                isAlertSuccess = false;
                emit(AdminDeviceControlMenuClickedErrorState());
              } else {
                emit(AdminDeviceControlGettingMenuItemState());
                final obj = AdminDeviceControlModel(
                    loginName: AppConstants.employeeLoginName,
                    userName: AppConstants.employeeCode,
                    serialNo: selectedSerailNo,
                    deviceModelNo: selectedDeviceModelNo);
                result = await AdminDeviceControlApi.clearLog(obj);
                if (result.runtimeType == String) {
                  alertMessage = result;
                  isAlertSuccess = false;
                  emit(AdminDeviceControlMenuClickedErrorState());
                } else {
                  alertMessage = "Log Cleared Successfully";
                  isAlertSuccess = true;
                  emit(AdminDeviceControlDbDownloadedState());
                }
              }
            } else if (index == 8) {
              if (selectedDeviceModelNo == "") {
                alertMessage = "Please Select a Device";
                isAlertSuccess = false;
                emit(AdminDeviceControlMenuClickedErrorState());
              } else {
                emit(AdminDeviceControlGettingMenuItemState());
                final obj = AdminDeviceControlModel(
                    loginName: AppConstants.employeeLoginName,
                    userName: AppConstants.employeeCode,
                    serialNo: selectedSerailNo,
                    deviceModelNo: selectedDeviceModelNo);
                result = await AdminDeviceControlApi.openDoor(obj);
                if (result.runtimeType == String) {
                  alertMessage = result;
                  isAlertSuccess = false;
                  emit(AdminDeviceControlMenuClickedErrorState());
                } else {
                  alertMessage = "Time set done Successfully";
                  isAlertSuccess = true;
                  emit(AdminDeviceControlDbDownloadedState());
                }
              }
            } else if (index == 9) {
              {
                selectedUserList = [];
                isAllUserSelected = false;
                emit(AdminDeviceControlGettingMenuItemState());
                final obj = AdminDeviceControlModel(
                  loginName: AppConstants.employeeLoginName,
                  userName: AppConstants.employeeCode,
                  deviceModelNo: selectedDevice["MachineType"],
                );
                result = await AdminDeviceControlApi.loadFromDB(obj);
                if (result.runtimeType == String) {
                  alertMessage = result;
                  isAlertSuccess = false;
                  emit(AdminDeviceControlMenuClickedErrorState());
                } else {
                  dbUserList = result;
                  isDbDownloaded = true;
                  alertMessage = "Db Downloaded Successfully";
                  isAlertSuccess = true;
                  emit(AdminDeviceControlGotMenuItemState());
                }
              }
            } else if (index == 10) {
              final userId = getUserList();
              if (selectedDeviceModelNo == "") {
                alertMessage = "Please Select a Device";
                isAlertSuccess = false;
                emit(AdminDeviceControlMenuClickedErrorState());
              } else if (userId == "Please Select A User") {
                alertMessage = "Please Select a User";
                isAlertSuccess = false;
                emit(AdminDeviceControlMenuClickedErrorState());
              } else {
                emit(AdminDeviceControlGettingMenuItemState());
                final obj = AdminDeviceControlModel(
                    loginName: AppConstants.employeeLoginName,
                    userName: AppConstants.employeeCode,
                    userId: userId,
                    serialNo: selectedSerailNo,
                    deviceModelNo: selectedDeviceModelNo);
                result = await AdminDeviceControlApi.setAdmin(obj);
                if (result.runtimeType == String) {
                  alertMessage = result;
                  isAlertSuccess = false;
                  emit(AdminDeviceControlMenuClickedErrorState());
                } else {
                  alertMessage = "Admin Set Successfully";
                  isAlertSuccess = true;
                  emit(AdminDeviceControlDbDownloadedState());
                }
              }
            }
            // }
            // else {
            //   if (index == 6) {
            //     {
            //       emit(AdminDeviceControlGettingMenuItemState());
            //       final obj = AdminDeviceControlModel(
            //           loginName: AppConstants.employeeLoginName,
            //           userName: AppConstants.employeeCode,
            //           userId: userController.text,
            //           deviceModelNo: selectedDeviceModelNo);
            //       result = await AdminDeviceControlApi.loadFromDB(obj);
            //       if (result.runtimeType == String) {
            //         emit(AdminDeviceControlMenuClickedErrorState(msg: result));
            //       } else {
            //         dbUserList = result;
            //         isDbLoaded = true;
            //         emit(AdminDeviceControlGotMenuItemState());
            //       }
            //     }
            //   } else {
            //     emit(AdminDeviceControlMenuClickedErrorState(
            //         msg: "Please Load db First"));
            //   }
            // }
          }
        }
      },
    );
    on<AdminDeviceControlCheckBoxClickedEvent>(
      (event, emit) {
        if (event.index == -1) {
          isAllUserSelected = !isAllUserSelected;
          selectedUserList.clear();
          if (isAllUserSelected) {
            for (int i = 0; i < dbUserList!.length; i++) {
              selectedUserList.add(i);
            }
          }
        } else {
          isAllUserSelected = false;
          selectedUserList.contains(event.index)
              ? selectedUserList.remove(event.index)
              : selectedUserList.add(event.index);
          if (selectedUserList.length == dbUserList!.length) {
            isAllUserSelected = true;
          }
        }
        emit(AdminDeviceControlCheckBoxChangedState());
      },
    );
  }
  ///////////////// variables /////////////
  dynamic selectedDevice;
  bool isSuccess = false;
  bool isGotUserList = false;
  bool isDbDownloaded = false;
  // bool isDbLoaded = false;
  bool isDownloadingUser = false;
  bool isAllUserSelected = false;
  bool? isAlertSuccess;
  String alertMessage = "Select Device";
  final key = GlobalKey<DropdownSearchState>();

  String selectedDeviceModelNo = "";
  String selectedSerailNo = "";
  String status = "Select Device";
  String dbStatus = "Please Download DB First";
  final TextEditingController deviceController = TextEditingController();
  final TextEditingController userController = TextEditingController();

  Map<String, String> connectDeviceResponse = {
    "1": "Success",
    "0": "Connect Failed",
    "-1": "Under Maintainance",
    "-2": "This Model Not Support Hardware Setup",
  };
  List<dynamic> userList = [];
  List<dynamic> deviceList = [];
  List<dynamic> seletcedDeviceListForMenu = [];
  List<dynamic>? dbUserList;
  List<int> selectedUserList = [];
  List<String> operationList = [
    "Upload \nUsers",
    "Download Users",
    "Delete \nAll Users",
    "Delete \nFrom DB",
    "Remove Admin",
    "Delete User",
    // "Load From DB",
    "Upload Name",
    "Clear Log",
    "Open Door",
    "Load DataBase",
    "Set Admin",
  ];
  ///////////////////// functions /////////////////////

  getDeviceModel() {
    Set<String> deviceModelList = {};
    Set<String> deviceSerialList = {};
    for (int i = 0; i < seletcedDeviceListForMenu.length; i++) {
      for (var element in deviceList) {
        if (element["Device_Name"] == seletcedDeviceListForMenu[i]) {
          deviceModelList.add(element["MachineType"]);
          deviceSerialList.add(element["Device_SerialNo"]);
          continue;
        }
      }
    }
    selectedDeviceModelNo = deviceModelList.join(",");
    selectedSerailNo = deviceSerialList.join(",");
    ////print(selectedDeviceModelNo);
    ////print(selectedSerailNo);
  }

  getDevice(String deviceName) {
    ////print("length=${seletcedDeviceListForMenu.length}");

    for (var element in deviceList) {
      if (element["Device_Name"] == deviceName) {
        return element;
      }
    }
  }

  String getUserList() {
    String result = "";
    if (selectedUserList.isEmpty) {
      return "Please Select A User";
    }
    for (int i = 0; i < selectedUserList.length; i++) {
      result += "${dbUserList![selectedUserList[i]]["user_id"]},";
    }
    ////print(result);
    return result.substring(0, result.length - 1);
  }
}

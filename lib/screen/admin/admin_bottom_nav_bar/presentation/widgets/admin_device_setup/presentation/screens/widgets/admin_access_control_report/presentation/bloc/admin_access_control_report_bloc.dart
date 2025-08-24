import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_access_control_report/data/model/admin_access_control_model.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_access_control_report/data/repository/admin_access_control_report_api.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_remote_enroll/data/model/admin_remote_enroll_model.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_remote_enroll/data/repository/admin_remote_enroll_api.dart';
import 'package:biometrics/screen/admin/master_screen/data/reporsitory/employee_master_api.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'admin_access_control_report_event.dart';
part 'admin_access_control_report_state.dart';

class AdminAccessControlReportBloc
    extends Bloc<AdminAccessControlReportEvent, AdminAccessControlReportState> {
  AdminAccessControlReportBloc()
      : super(AdminAccessControlReportInitialState()) {
    on<AdminAccessControlReportGetAllEmployeesEvent>(
      (event, emit) async {
        employeeList = [];
        tempEmployeeList = [];
        emit(AdminAccessControlReportGettingAllEmployeesState());
        final result = await EmployeeMasterAPi.getAllEmployees();
        if (result.runtimeType == String) {
          emit(AdminAccessControlReportGotEmployeeErrorState(msg: result));
        } else {
          employeeList = result;
          tempEmployeeList.addAll(result);
          emit(AdminAccessControlReportGotEmployeeSuccessState());
        }
      },
    );
    on<AdminAccessControlReportSearchEvent>(
      (event, emit) async {
        search();
        emit(AdminAccessControlReportSearchState());
      },
    );
    on<AdminAccessControlReportEditClickedEvent>(
      (event, emit) async {
        clearAll();
        selectedEmployee = event.employee;
        empNameController.text = selectedEmployee["EmpName"];
        empCodeController.text = selectedEmployee["EmpCode"];
        validityStartController.text =
            dateChanger(selectedEmployee["Validitystart"] ?? "");
        validityEndController.text =
            dateChanger(selectedEmployee["validityENd"] ?? "");
        emit(AdminAccessControlReportInitialState());
      },
    );

    on<AdminAccessControlReportDeviceSelectedEvent>((event, emit) async {
      selectedDevice = event.device;
      status = "Select Device";
      isSuccess = false;
      emit(AdminAccessControlReportInitialState());
    });
    on<AdminAccessControlConnectClickedEvent>((event, emit) async {
      if (deviceController.text.isEmpty) {
        emit(AdminAccessControlReportDeviceConnectErrorState(
            msg: "Please Select a Device"));
      } else {
        isSuccess = false;
        emit(AdminAccessControlReportDeviceConnectingState());

        final obj = AdminRemoteEnrollModel(
            deviceModelNo: selectedDevice["MachineType"],
            serialNo: selectedDevice["Device_SerialNo"]);
        final result = await AdminRemoteEnrollApi.connectDevice(obj);
        if (connectDeviceResponse.containsKey(result)) {
          status = connectDeviceResponse[result].toString();
          if (status == "Success") {
            isSuccess = true;
            emit(AdminAccessControlReportDeviceConnectSuccessState());
          } else {
            emit(AdminAccessControlReportDeviceConnectErrorState(msg: status));
          }
        } else {
          emit(AdminAccessControlReportDeviceConnectErrorState(msg: result));
        }
      }
    });
    on<AdminAccessControlReportPassDeviceEvent>(
      (event, emit) {
        deviceList = event.devices;
        emit(AdminAccessControlReportInitialState());
      },
    );
    on<AdminAccessControlSaveClickedEvent>(
      (event, emit) async {
        if (validityStartController.text.isEmpty) {
          emit(AdminAccessControlSaveErrorState(
              msg: "Please Select Validity Start Date"));
        } else if (validityEndController.text.isEmpty) {
          emit(AdminAccessControlSaveErrorState(
              msg: "Please Select Validity End Date"));
        } else {
          emit(AdminAccessControlSavingState());
          //print(selectedDevice);
          final obj = AdminAccessControlModel(
              loginName: AppConstants.employeeLoginName.toString(),
              userName: AppConstants.employeeCode.toString(),
              serialNo: selectedDevice["Device_SerialNo"],
              modelNo: selectedDevice["MachineType"],
              empId: selectedEmployee["empid"],
              validityStart: validityStartController.text,
              validityEnd: validityEndController.text);
          final result = await AdminAccessControlReportApi.assignValidity(obj);
          if (result.runtimeType == String) {
            emit(AdminAccessControlSaveErrorState(msg: result));
          } else {
            add(AdminAccessControlReportGetAllEmployeesEvent());
            emit(AdminAccessControlSaveSuccessState());
          }
        }
      },
    );
  }

  Map<String, String> connectDeviceResponse = {
    "1": "Success",
    "0": "Connect Failed",
    "-1": "Under Maintainance",
    "-2": "This Model Not Support Hardware Setup",
  };
  String status = "Select Device";
  dynamic selectedDevice;
  dynamic selectedEmployee;
  bool isSuccess = false;
  List<dynamic> employeeList = [];
  List<dynamic> tempEmployeeList = [];
  List<dynamic> deviceList = [];
  final searchController = TextEditingController();

  final deviceController = TextEditingController();
  final empNameController = TextEditingController();
  final empCodeController = TextEditingController();
  final validityStartController = TextEditingController();
  final validityEndController = TextEditingController();
  ///// functions /////

  void search() {
    employeeList.clear();
    for (int i = 0; i < tempEmployeeList.length; i++) {
      final name = tempEmployeeList[i]["EmpName"].toString().toLowerCase();
      final code = tempEmployeeList[i]["EmpCode"].toString().toLowerCase();
      final query = searchController.text.trim().toLowerCase();

      if (name.contains(query) || code.contains(query)) {
        employeeList.add(tempEmployeeList[i]);
      }
    }
  }


  void clearAll() {
    status = "Select Device";
    selectedDevice;
    isSuccess = false;
    deviceList = [];
    searchController.clear();

    deviceController.clear();
    empNameController.clear();
    empCodeController.clear();
    validityStartController.clear();
    validityEndController.clear();
  }

  datePicker(BuildContext context, int index) async {
    final picked = await showDatePicker(
        context: context,
        initialEntryMode: DatePickerEntryMode.calendarOnly,
        firstDate: DateTime(2024),
        lastDate: DateTime(2100));
    if (picked != null) {
      if (index == 1) {
        validityStartController.text =
            "${picked.year}-${picked.month}-${picked.day}";
      } else if (index == 2) {
        validityEndController.text =
            "${picked.year}-${picked.month}-${picked.day}";
      }
    }
  }

  dateChanger(String? date) {
    if (date == null || date.isEmpty || date == "") return "";
    final split = date.split("/");
    return "${split[2]}-${split[1]}-${split[0]}";
  }
}

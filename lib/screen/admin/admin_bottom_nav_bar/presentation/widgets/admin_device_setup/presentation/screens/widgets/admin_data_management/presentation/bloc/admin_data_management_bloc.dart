import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_data_management/data/model/admin_data_management_model.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_data_management/data/repository/admin_data_management_api.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'admin_data_management_event.dart';
part 'admin_data_management_state.dart';

class AdminDataManagementBloc
    extends Bloc<AdminDataManagementEvent, AdminDataManagementState> {
  AdminDataManagementBloc() : super(AdminDataManagementInitialState()) {
    on<AdminDataManagementDeviceSelectedEvent>((event, emit) {
      selectedDevice = event.data;
      status = "Select Device";
      isSuccess = false;
      isGateOpen = false;
      emit(AdminDataManagementInitialState());
    });
    on<AdminDataManagementClearAllEvent>((event, emit) {
      clearAll();
      emit(AdminDataManagementInitialState());
    });
    on<AdminDataManagementConnectClickedEvent>((event, emit) async {
      if (deviceController.text.isEmpty) {
        emit(AdminDataManagementDeviceNotSelectedState(
            msg: "Please Select a Device"));
      } else {
        emit(AdminDataManagementConnectingState());
        final obj = AdminDataManagementModel(
            deviceModelNo: selectedDevice["MachineType"],
            serialNo: selectedDevice["Device_SerialNo"]);
        final result = await AdminDataManagementApi.connectDevice(obj);
        isSuccess = false;

        if (connectDeviceResponse.containsKey(result)) {
          // responseNumber = result;
          status = connectDeviceResponse[result].toString();
          if (status == "Success") {
            isSuccess = true;
            emit(AdminDataManagementDeviceConnectSuccessState());
          } else {
            emit(AdminDataManagementDeviceConnectErrorState(msg: status));
          }
        } else {
          emit(AdminDataManagementDeviceConnectErrorState(msg: result));
        }
      }
    });
    on<AdminDataManagementOpenGateEvent>((event, emit) async {
      emit(AdminDataManagementOpeningGateState());
      final obj = AdminDataManagementModel(
          deviceModelNo: selectedDevice["MachineType"],
          serialNo: selectedDevice["Device_SerialNo"],
          status: 1);
      final result = await AdminDataManagementApi.openGate(obj);

      if (result.runtimeType == String) {
        emit(AdminDataManagementOpenGateErrorState(msg: result));
      } else {
        isGateOpen = true;
        emit(AdminDataManagementOpenGateSuccessState());
      }
    });
    on<AdminDataManagementDatePickedEvent>((event, emit) async {
      final date = event.date;
      if (event.index == 1) {
        fromDateController.text = "${date.year}-${date.month}-${date.day}";
      } else if (event.index == 2) {
        toDateController.text = "${date.year}-${date.month}-${date.day}";
      } else if (event.index == 3) {
        proceesDataFromDateController.text =
            "${date.year}-${date.month}-${date.day}";
      } else if (event.index == 4) {
        proceesDataToDateController.text =
            "${date.year}-${date.month}-${date.day}";
      }
      emit(AdminDataManagementDateChangedState());
    });
    on<AdminDataManagementDownloadDataClickedEvent>((event, emit) async {
      if (fromDateController.text.trim().isEmpty) {
        emit(AdminDataManagementDateErrorState(
            msg: "Please Select the From Date"));
      } else if (toDateController.text.trim().isEmpty) {
        emit(AdminDataManagementDateErrorState(
            msg: "Please Select the To Date"));
      } else {
        emit(AdminDataManagementDownloadingDataState());
        final obj = AdminDataManagementModel(
          loginName: AppConstants.employeeLoginName,
          userName: AppConstants.employeeCode,
          deviceModelNo: selectedDevice["MachineType"],
          serialNo: selectedDevice["Device_SerialNo"],
          fromDate: fromDateController.text.trim(),
          toDate: toDateController.text.trim(),
        );
        final result = await AdminDataManagementApi.downloadData(obj);
        ////print("result vann = $result");
        if (result.runtimeType == String) {
          toDateController.clear();
          fromDateController.clear();
          emit(AdminDataManagementDownloadDataErrorState(
              msg: result == "0"
                  ? "Can't donwload Data, Please try again"
                  : result));
        } else {
          var result;
          await Future.delayed(
            const Duration(seconds: 12),
            () async {
              result = await AdminDataManagementApi.viewAttendanceData(obj);
            },
          );
          if (result.runtimeType == String) {
            toDateController.clear();
            fromDateController.clear();
            emit(AdminDataManagementDownloadDataErrorState(msg: result));
          } else {
            toDateController.clear();
            fromDateController.clear();
            downloadDataList = result;
            emit(AdminDataManagementDownloadDataSuccessState());
          }
        }
      }
    });
    on<AdminDataManagementProcessDataClickedEvent>((event, emit) async {
      if (proceesDataFromDateController.text.trim().isEmpty) {
        emit(AdminDataManagementDateErrorState(
            msg: "Please Select a From Date"));
      } else if (proceesDataToDateController.text.trim().isEmpty) {
        emit(AdminDataManagementDateErrorState(msg: "Please Select a To Date"));
      } else {
        emit(AdminDataManagementProcessingDataState());
        final obj = AdminDataManagementModel(
            loginName: AppConstants.employeeLoginName,
            userName: AppConstants.employeeCode,
            fromDate: proceesDataFromDateController.text,
            toDate: proceesDataToDateController.text);
        final result = await AdminDataManagementApi.processData(obj);
        if (result.runtimeType == String) {
          emit(AdminDataManagementProcessingDataErrorState(msg: result));
        } else {
          emit(AdminDataManagementProcessingDataSuccessState(
              msg: "Attendance Process complete"));
        }
        proceesDataFromDateController.clear();
        proceesDataToDateController.clear();
      }
    });
  }
  dynamic selectedDevice;
  final TextEditingController deviceController = TextEditingController();
  final TextEditingController fromDateController = TextEditingController();
  final TextEditingController toDateController = TextEditingController();
  final TextEditingController proceesDataFromDateController =
      TextEditingController();
  final TextEditingController proceesDataToDateController =
      TextEditingController();
  Map<String, String> connectDeviceResponse = {
    "1": "Success",
    "0": "Connect Failed",
    "-1": "Under Maintainance",
    "-2": "This Model Not Support Hardware Setup",
  };
  List<dynamic> downloadDataList = [];
  String status = "Select Device";
  bool isSuccess = false;
  bool isGateOpen = false;

  ///// Functions /////

  clearAll() {
    selectedDevice = null;
    deviceController.clear();
    toDateController.clear();
    fromDateController.clear();
    proceesDataFromDateController.clear();
    proceesDataToDateController.clear();
    isSuccess = false;
    status = "Select Device";
  }
}

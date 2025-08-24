import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/machine_master/machine_master_add_device_model.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/machine_master/machine_master_delete_model.dart';
import 'package:biometrics/screen/admin/master_screen/data/reporsitory/machine_master_api.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'machine_master_event.dart';
part 'machine_master_state.dart';

class MachineMasterBloc extends Bloc<MachineMasterEvent, MachineMasterState> {
  MachineMasterBloc() : super(MachineMasterInitialState()) {
    on<MachineMasterGetAllMachineEvent>((event, emit) async {
      emit(MachineMasterGettingAllMachineState());
      final result = await MachineMasterApi.getAllDevice();
      if (result.runtimeType == String) {
        emit(MachineMasterGotAllMachineErrorState(msg: result));
      } else {
        deviceList = result;
        emit(MachineMasterGotAllMachineSuccessState());
      }
    });
    on<MachineMasterGetAllBranchEvent>((event, emit) async {
      emit(MachineMasterGettingAllBranchState());
      add(MachineMasterGetAllDeviceModelEvent());
      final result = await MachineMasterApi.getAllBranch();
      if (result.runtimeType == String) {
        emit(MachineMasterGotAllBranchErrorState(msg: result));
      } else {
        branchList = result;
        emit(MachineMasterGotAllBranchSuccessState());
      }
    });
    on<MachineMasterGetAllDeviceModelEvent>((event, emit) async {
      emit(MachineMasterGettingAllDeviceModelState());
      final result = await MachineMasterApi.getAllModel();
      if (result.runtimeType == String) {
        emit(MachineMasterGotAllDeviceModelErrorState(msg: result));
      } else {
        deviceModelList = result;
        emit(MachineMasterGotAllDeviceModelSuccessState());
      }
    });

    on<MachineMasterVariableClearEvent>((event, emit) {
      clearAll();
      emit(MachineMasterVariableClearedState());
    });
    on<MachineMasterBranchSelectedEvent>((event, emit) {
      branchId = event.id.toString();
      emit(MachineMasterVariableClearedState());
    });
    on<MachineMasterGetDevicePortEvent>((event, emit) async {
      final result = await MachineMasterApi.getDevicePort(
          event.model ?? deviceModelController.text);
      if (result.runtimeType == String) {
        emit(MachineMasterGotDeviceModelPortErrorState(msg: result));
      } else {
        devicePortController.text = result["ServerPort"];
        deviceIPController.text = result["ServerIP"];
        emit(MachineMasterGotDevicePortSuccessState());
      }
    });
    on<MachineMasterSaveClickedEvent>((event, emit) async {
      final checkField = checkFields();
      if (checkField == "Success") {
        emit(MachineMasterSavingState());
        final obj = MachineMasterAddDeviceModel(
            loginName: AppConstants.employeeLoginName.toString(),
            employeeCode: AppConstants.employeeCode.toString(),
            id: idToEdit,
            machineNo: deviceNoController.text.trim(),
            deviceSerialNo: deviceSerialController.text.trim(),
            mode: modeController.text,
            deviceModel: deviceModelController.text.trim(),
            branch: branchId,
            deviceName: deviceNameController.text.trim(),
            srnoForsynchronizationEnrollment:
                key.currentState?.getSelectedItems.join(",") ?? "",
            devicePort: devicePortController.text.trim(),
            timeZone: timeZoneController.text.trim());
        final result = isEdit
            ? await MachineMasterApi.updateDevice(obj)
            : await MachineMasterApi.addDevice(obj);
        if (result.runtimeType == String) {
          emit(MachineMasterSaveErrorState(msg: result));
        } else {
          emit(MachineMasterSaveSuccessState(
              msg: "Machine ${isEdit ? "Updated" : "Added"} Succesffully"));
          add(MachineMasterVariableClearEvent());
          add(MachineMasterGetAllMachineEvent());
        }
      } else {
        emit(MachineMasterFieldErrorState(msg: checkField));
      }
    });
    on<MachineMasterEditClickedEvent>(
      (event, emit) async {
        clearAll();
        add(MachineMasterGetDevicePortEvent(model: event.data["MachineType"]));
        await Future.delayed(const Duration(milliseconds: 100));
        await assigning(event.data);
        emit(MachineMasterEditClickedState());
      },
    );
    on<MachineMasterDropDownChangedEvent>(
      (event, emit) async {
        selectedSrynchronisationList =
            key.currentState?.getSelectedItems as List<String>;

        emit(MachineMasterDropDownChangedState());
      },
    );
    on<MachineMasterDeleteClickedEvent>(
      (event, emit) async {
        final obj = MachineMasterDeleteModel(
            loginName: AppConstants.employeeLoginName.toString(),
            employeeCode: AppConstants.employeeCode.toString(),
            id: event.data["MachineId"],
            deviceSrno: event.data["Device_SerialNo"] ?? "");
        final result = await MachineMasterApi.deleteDevice(obj);
        if (result.runtimeType == String) {
          emit(MachineMasterDeleteErrorState(msg: result));
        } else {
          emit(MachineMasterDeleteSuccessState());
          add(MachineMasterGetAllMachineEvent());
        }
      },
    );
  }
  bool isEdit = false;
  List<String> mode = ["In", "Out", "In/Out"];
  String idToEdit = "";
  String branchTitle = "Select Branch";
  String modeTitle = "Select Mode";
  String deviceModelTitle = "Select Device Model";
  String branchId = "";
  List<dynamic> deviceList = [];
  List timeZoneList = [
    "UTC-11:00	Pacific/Midway",
    "UTC-10:00	Pacific/Honolulu",
    "UTC-09:00	America/Anchorage",
    "UTC-08:00	America/Los_Angeles",
    "UTC-07:00	America/Denver",
    "UTC-06:00	America/Chicago",
    "UTC-05:00	America/New_York",
    "UTC-04:00	America/Halifax",
    "UTC-03:30	America/St_Johns 1",
    "UTC-01:00	Atlantic/Reykjavik",
    "UTC+00:00	Europe/London",
    "UTC+01:00	Europe/Paris",
    "UTC+03:00	Europe/Moscow",
    "UTC+04:00	Asia/Dubai",
    "UTC+05:30	Asia/Kolkata",
    "UTC+07:00	Asia/Bangkok",
    "UTC+09:00	Asia/Tokyo",
    "UTC+10:00	Australia/Sydney",
    "UTC+12:00	Pacific/Auckland",
    "UTC+13:00	Pacific/Tongatapu",
    "UTC+14:00	Kiritimati Island",
  ];
  List<dynamic> branchList = [];
  List<dynamic> deviceModelList = [];
  List<String> selectedSrynchronisationList = [];
  final TextEditingController deviceNoController = TextEditingController();
  final TextEditingController deviceSerialController = TextEditingController();
  final TextEditingController deviceModelController = TextEditingController();
  final TextEditingController modeController = TextEditingController();
  final TextEditingController branchController = TextEditingController();
  final TextEditingController deviceNameController = TextEditingController();

  final GlobalKey<DropdownSearchState<String>> key =
      GlobalKey<DropdownSearchState<String>>();

  final TextEditingController devicePortController = TextEditingController();
  final TextEditingController deviceIPController = TextEditingController();
  final TextEditingController timeZoneController = TextEditingController();

  /////// Funcions //////////

  void clearAll() {
    isEdit = false;
    branchId = "";
    idToEdit = "";
    deviceNoController.clear();
    deviceSerialController.clear();
    deviceModelController.clear();
    modeController.clear();
    branchController.clear();
    selectedSrynchronisationList.clear();
    deviceNameController.clear();
    devicePortController.clear();
    deviceIPController.clear();
    timeZoneController.clear();
    key.currentState?.clear();
  }

  String checkFields() {
    if (deviceNoController.text.trim().isEmpty) {
      return "Please enter the device Number";
    } else if (deviceSerialController.text.trim().isEmpty) {
      return "Please enter thedevice Serial Field";
    } else if (deviceModelController.text.trim().isEmpty) {
      return "Please enter the Device Model";
    } else if (branchController.text.trim().isEmpty) {
      return "Please Select a Branch";
    } else if (deviceNameController.text.trim().isEmpty) {
      return "Please enter the Device Name";
    } else if (devicePortController.text.trim().isEmpty) {
      return "Please enter the Device Port";
    } else if (timeZoneController.text.trim().isEmpty) {
      return "Please enter the Time Zone";
    } else {
      return "Success";
    }
  }

  Future<void> assigning(dynamic data) async {
    isEdit = true;
    idToEdit = data["MachineId"].toString();
    deviceNoController.text = data["MachineNo"].toString();
    deviceSerialController.text = data["Device_SerialNo"].toString();
    deviceModelController.text = data["MachineType"];
    devicePortController.text = data["DevicePort"];
    deviceNameController.text = data["Device_Name"];
    branchId = data["BranchId"].toString();
    findBranch();
    if (data["Srno_for_synchronizationEnrollment"].isNotEmpty) {
      selectedSrynchronisationList =
          (data["Srno_for_synchronizationEnrollment"].toString().split(","));
    }

    ////print("Ddjdjfhjhjfhdj $selectedSrynchronisationList");
    key.currentState?.changeSelectedItems(selectedSrynchronisationList);
    ////print("add aayo ${key.currentState?.getSelectedItems}");

    modeController.text = data["Device_In_Out_Mode"];
    timeZoneController.text = data["TimeZone"] ?? "";
  }

  findBranch() {
    for (int i = 0; i < branchList.length; i++) {
      if (branchList[i]["BranchId"].toString() == branchId) {
        // branch = branchList[i]["Branch_Name"];
        branchController.text = branchList[i]["Branch_Name"];
        return;
      }
    }
  }
}

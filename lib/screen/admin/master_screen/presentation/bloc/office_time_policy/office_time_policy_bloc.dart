import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/office_time_policy/office_time_delete_api_modal.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/office_time_policy/office_time_policy_api_modal.dart';
import 'package:biometrics/screen/admin/master_screen/data/reporsitory/office_time_policy_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'office_time_policy_event.dart';
part 'office_time_policy_state.dart';

class OfficeTimePolicyBloc
    extends Bloc<OfficeTimePolicyEvent, OfficeTimePolicyState> {
  OfficeTimePolicyBloc() : super(OfficeTimePolicyInitialState()) {
    on<OfficeTimePolicyEvent>((event, emit) async {
      emit(OfficeTimePolicyGettingAllState());
      officePolicyList = await OfficeTimePolicyApi.getAllPolicy();
      if (officePolicyList == null) {
        emit(OfficeTimePolicyGotAllErrorState());
      } else {
        emit(OfficeTimePolicyGotAllSuccessState());
      }
    });
    on<OfficeTimePolicyClearVariableEvent>(
      (event, emit) {
        clearAll();
        emit(OfficeTimePolicyVariableClearedState());
      },
    );
    on<OfficeTimePolicyCheckBoxChangedEvent>(
      (event, emit) {
        checkboxChange(event.number);
        emit(OfficeTimePolicyCheckBoxChangedState());
      },
    );
    on<OfficeTimePolicyRadioButtonChangedEvent>(
      (event, emit) {
        radioButtonChange(event.number);
        emit(OfficeTimePolicyRadioButtonChangedState());
      },
    );
    on<OfficeTimePolicyTimeSelectedEvent>(
      (event, emit) {
        timeAssigning(num: event.num, hour: event.hour, minute: event.minute);
        emit(OfficeTimePolicyTimeSelectedState());
      },
    );

    on<OfficeTimePolicySaveClickedEvent>(
      (event, emit) async {
        final checkFieldResult = checkFields();
        if (checkFieldResult == "Success") {
          emit(OfficeTimePolicySavingState());
          final obj = OfficeTimePolicyApiModal(
              loginName: AppConstants.employeeLoginName.toString(),
              employeeCode: AppConstants.employeeCode.toString(),
              id: idToEdit,
              policyName: policyNameController.text.trim(),
              lateHour: lateHourController.text.trim(),
              earlyHour: earlyHourController.text.trim(),
              presentHour: presentDurationController.text.trim(),
              halfDayWorkHour: halfDaysHoursController.text.trim(),
              requiredPunch:
                  requiredPunchList[requiredPunchController.text].toString(),
              singlePunchValue:
                  singlePunchList[singlePunchValueController.text].toString(),
              noofLateInAMonth: noOfLateInAMonthController.text.trim(),
              markIfLate: markifLateController.text.trim(),
              lateTime: isFromAttendance ? "CutDays" : "CutLeave",
              ignoreOtSetting: ignoreOTSettingController.text.trim(),
              lateSettingEnable: lateSettingEnable ? "1" : "0",
              enableShowLunchAsOT: enableShowLunchAsOt ? "1" : "0");
          final res = isEdit
              ? await OfficeTimePolicyApi.updatePolicy(obj)
              : await OfficeTimePolicyApi.insertPolicy(obj);
          if (res.runtimeType == String) {
            emit(OfficeTimePolicySaveErrorState(msg: res.toString()));
          } else {
            if (res == true) {
              emit(OfficeTimePolicySaveSuccessState(
                  msg:
                      "Office Policy ${isEdit ? "Updated" : "Added"} SuccessFully"));
              add(OfficeTimePolicyGetAllEvent());
            } else if (res == false) {
              emit(OfficeTimePolicySaveErrorState(
                  msg: "Error While Adding Policy"));
            }
          }
        } else {
          emit(OfficeTimePolicyFieldErrorState(msg: checkFieldResult));
        }
      },
    );
    on<OfficeTimePolicyDeleteClickedEvent>(
      (event, emit) async {
        final obj = OfficeTimeDeleteApiModal(
            loginName: AppConstants.employeeLoginName.toString(),
            employeeCode: AppConstants.employeeCode.toString(),
            id: event.id.toString());
        final res = await OfficeTimePolicyApi.deletePolicy(obj);
        if (res.runtimeType == String) {
          emit(OfficeTimePolicyDeleteErrorState(msg: res.toString()));
        } else {
          if (res == true) {
            emit(OfficeTimePolicyDeleteSuccessState());
            add(OfficeTimePolicyGetAllEvent());
          } else if (res == false) {
            emit(OfficeTimePolicyDeleteErrorState(
                msg: "Error While Deleting Policy"));
          }
        }
      },
    );
    on<OfficeTimePolicyEditClickedEvent>(
      (event, emit) {
        assignValues(event.data);
        emit(OfficeTimePolicyEditClickedState());
      },
    );
  }

  ///Lists /////
  Map<String, String> requiredPunchList = {
    "Multipunch": "5",
    "No Punch": "1",
  };
  Map<String, String> singlePunchList = {
    "Overwrite": "2",
    "Fix Time Out": "1",
  };
  List<String> cutDays = ["0%", "25%", "50%", "75%", "100%"];
  ///// variables /////

  List<dynamic>? officePolicyList = [];
  bool isEdit = false;
  String deductLeave = "Full Day";

  final TextEditingController policyNameController = TextEditingController();
  final TextEditingController lateHourController = TextEditingController();
  final TextEditingController earlyHourController = TextEditingController();
  final TextEditingController presentDurationController =
      TextEditingController();
  final TextEditingController halfDaysHoursController = TextEditingController();
  final TextEditingController requiredPunchController = TextEditingController();
  final TextEditingController singlePunchValueController =
      TextEditingController();
  final TextEditingController noOfLateInAMonthController =
      TextEditingController();
  final TextEditingController markifLateController = TextEditingController();
  // final TextEditingController lateTimeController = TextEditingController();
  final TextEditingController ignoreOTSettingController =
      TextEditingController();
  bool lateSettingEnable = false;
  bool isFromAttendance = true;
  bool enableShowLunchAsOt = false;
  String idToEdit = "";

//// functions /////

  void clearAll() {
    isEdit = false;
    idToEdit = "";
    policyNameController.clear();
    lateHourController.clear();
    earlyHourController.clear();
    presentDurationController.clear();
    halfDaysHoursController.clear();
    requiredPunchController.clear();
    singlePunchValueController.clear();
    noOfLateInAMonthController.clear();
    markifLateController.clear();
    // lateTimeController.clear();
    ignoreOTSettingController.clear();
    lateSettingEnable = false;
    enableShowLunchAsOt = false;
    isFromAttendance = true;
  }

  String checkFields() {
    if (policyNameController.text.trim().isEmpty) {
      return "Please fill the Policy Name";
    } else if (lateHourController.text.trim().isEmpty) {
      return "Please fill the Late Hour";
    } else if (earlyHourController.text.trim().isEmpty) {
      return "Please fill the Early Hour";
    } else if (presentDurationController.text.trim().isEmpty) {
      return "Please fill the Present Duaration ";
    } else if (halfDaysHoursController.text.trim().isEmpty) {
      return "Please fill the half Day Work Hour";
    } else if (requiredPunchController.text.trim().isEmpty) {
      return "Please fill the required Punch";
    } else if (singlePunchValueController.text.trim().isEmpty) {
      return "Please fill the Single Punch Value";
    } else if (noOfLateInAMonthController.text.trim().isEmpty) {
      return "Please fill the No of Late in a Month";
    } else if (markifLateController.text.trim().isEmpty) {
      return "Please fill the Cut Days Field";
    } else if (ignoreOTSettingController.text.trim().isEmpty) {
      return "Please fill the Ignore OT Settings Field";
    } else {
      return "Success";
    }
  }

  void checkboxChange(int num) {
    if (num == 1) {
      lateSettingEnable = !lateSettingEnable;
    } else if (num == 2) {
      enableShowLunchAsOt = !enableShowLunchAsOt;
    }
  }

  void radioButtonChange(int num) {
    if (num == 1 && !isFromAttendance) {
      isFromAttendance = true;
      markifLateController.clear();
    } else if (num == 2 && isFromAttendance) {
      isFromAttendance = false;
      markifLateController.clear();
    }
  }

  void timeAssigning(
      {required int num, required int hour, required int minute}) {
    if (num == 1) {
      lateHourController.text = "$hour:$minute";
    } else if (num == 2) {
      earlyHourController.text = "$hour:$minute";
    } else if (num == 3) {
      presentDurationController.text = "$hour:$minute";
    } else if (num == 4) {
      halfDaysHoursController.text = "$hour:$minute";
    } else if (num == 5) {
      ignoreOTSettingController.text = "$hour:$minute";
    }
  }

  assignValues(dynamic data) async {
    isEdit = true;
    // log("edit=${data["RequiredPunch"]}");
    idToEdit = data["OTimePoliceId"].toString();
    policyNameController.text = data["OfficeTimePolicyName"];
    lateHourController.text = splitTime(data["LateHour"].toString());
    earlyHourController.text = splitTime(data["EarlyHour"].toString());
    ignoreOTSettingController.text = splitTime(data["IgnoreOTSetting"] ?? "");
    presentDurationController.text =
        splitTime(data["PresentDuration"].toString());
    halfDaysHoursController.text =
        splitTime(data["HalfDayWorkHour"].toString());
    requiredPunchController.text = data["RequiredPunch"].toString();
    singlePunchValueController.text = singlePunchList.entries
        .firstWhere(
          (element) => element.key == data["SinglePunchValue"].toString(),
        )
        .key;
    lateSettingEnable = data["LateSettingEnable"] == 0 ? false : true;
    noOfLateInAMonthController.text = data["NoOfLateInAMonth"].toString();
    markifLateController.text = data["MarkifLate"];
    isFromAttendance = data["Latetime"] == "CutDays" ? true : false;
    enableShowLunchAsOt = data["EnableShowLunchAsOt"] == 0 ? false : true;
    // log("editv =${requiredPunchController}");
  }

  String splitTime(String val) {
    if (val == "null" || val == "0" || val == "") {
      return "0:0";
    }
    final splitString = val.split(".");
    return "${splitString[0]}:${splitString[1]}";
  }
}

import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/shift_master/shift_master_api_modal.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/shift_master/shift_master_delete_api_modal.dart';
import 'package:biometrics/screen/admin/master_screen/data/reporsitory/shift_master_api.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/shift_master/shift_master_event.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/shift_master/shift_master_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ShiftMasterBloc extends Bloc<ShiftMasterEvent, ShiftMasterState> {
  ShiftMasterBloc() : super(ShiftMasterInitialState()) {
    on<ShiftMasterClearVaribleEvent>(
      (event, emit) {
        clearAll();
        emit(ShiftMasterVaribleClearedState());
      },
    );
    on<ShiftMasterGetAllShiftEvent>(
      (event, emit) async {
        emit(ShiftMasterGettingAllShiftState());
        shiftMasterList = await ShiftMasterApi.getAllShift();
        if (shiftMasterList == null) {
          emit(ShiftMasterGotAllShiftErrorState());
        } else {
          emit(ShiftMasterGotAllShiftSuccessState());
        }
      },
    );
    on<ShiftMasterGetAllHalfDayShiftEvent>(
      (event, emit) async {
        emit(ShiftMasterGettingAllShiftState());
        List<dynamic> halfDayList = await ShiftMasterApi.getAllHalfDayShift();
        extractMap(halfDayList);
        halfDayShiftController.text = halfDayShiftList.keys.first;
        emit(ShiftMasterGettingAllHalfDayShiftState());
      },
    );
    on<ShiftMasterClearDurationEvent>(
      (event, emit) {
        durationController.text = " 00:00";
        emit(ShiftMasterClearDurationState());
      },
    );
    on<ShiftMasterCheckDurationEvent>(
      (event, emit) {
        calculateDuration();
        emit(ShiftMasterCheckDurationState());
      },
    );

    on<ShiftMasterChechBoxChangedEvent>(
      (event, emit) {
        changeSecondWeeklyOffDays(event.toChange);
        emit(ShiftMasterSecondWeekOffChangedState());
      },
    );
    on<ShiftMasterSaveClickedEvent>(
      (event, emit) async {
        final checkField = checkFields();
        if (checkField == "Success") {
          final obj = ShiftMasterApiModal(
              loginName: AppConstants.employeeLoginName.toString(),
              employeeCode: AppConstants.employeeCode.toString(),
              id: idToEdit,
              shiftCode: shiftCodeController.text.trim(),
              startTime: shiftStartController.text.trim(),
              endTime: shiftEndController.text.trim(),
              duration: durationController.text.trim(),
              isNightShift: isNightShiftController.text.trim(),
              firstWeeklyOff: firstWeeklyOffController.text.trim(),
              secondWeeklyOff: secondWeeklyOffController.text.trim(),
              secondWOType: secondWOTypeController.text.trim(),
              halfDayShift:
                  halfDayShiftList[halfDayShiftController.text].toString(),
              secondWeekOffDays:
                  "${isOne ? "1," : ""}${isTwo ? "2," : ""}${isThree ? "3," : ""}${isFour ? "4," : ""}${isFive ? "5," : ""} ",
              removeDuplicatePunch: removePunchController.text.trim(),
              maxEarlyHourAllow: earlyHourController.text.trim(),
              maxOTAllow: otAllowController.text.trim(),
              noofPresentforWeeklyOff: presentController.text.trim(),
              oTCalculation:
                  otCalculationList[otCalculationController.text].toString(),
              workingCalculation:
                  workingCalculationList[workingCalculationController.text]
                      .toString(),
              singlePunchPolicy:
                  singlePunchPolicy[singlePunchPolicyController.text]
                      .toString(),
              aAA: isAAA ? "1" : "0",
              lWOL: isLwol ? "1" : "0");
          final result = isEdit
              ? await ShiftMasterApi.updateShift(obj)
              : await ShiftMasterApi.insertShift(obj);
          if (result) {
            emit(ShiftMasterSaveSuccessState(
                msg: "Shift ${isEdit ? "Updated" : "Added"} SuccessFully"));
            add(ShiftMasterClearVaribleEvent());
            add(ShiftMasterGetAllShiftEvent());
          } else {
            emit(ShiftMasterSaveErrorState(msg: "Error while Adding Data"));
          }
        } else {
          emit(ShiftMasterFieldErrorState(msg: checkField));
        }
      },
    );
    on<ShiftMasterDeleteClickedEvent>(
      (event, emit) async {
        final obj = ShiftMasterDeleteApiModal(
            loginName: AppConstants.employeeLoginName.toString(),
            userName: AppConstants.employeeCode.toString(),
            id: event.id);
        final result = await ShiftMasterApi.deleteShift(obj);

        if (result) {
          emit(ShiftMasterDeleteSuccessState());
          add(ShiftMasterGetAllShiftEvent());
        } else {
          emit(ShiftMasterDeleteErrorState());
        }
      },
    );
    on<ShiftMasterEditClickedEvent>(
      (event, emit) async {
        List<dynamic> halfDayList = await ShiftMasterApi.getAllHalfDayShift();
        extractMap(halfDayList);
        assingValues(event.data);
        emit(ShiftMasterEditClickedState());
      },
    );
  }

  //// Variables ////

  bool isEdit = false;

  /// Lists ///
  List<dynamic>? shiftMasterList = [];

  List<String> days = [
    "None",
    "Sunday",
    "Monday",
    "Tuesday",
    "Wednesday",
    "Thursday",
    "Friday",
    "Saturday"
  ];
  List<String> shiftType = ["None", "Half", "Full"];
  List<String> nightShift = ["Yes", "No"];
  Map<String, String> singlePunchPolicy = {
    "None": "0",
    "Absent on Single Punch": "1",
    "Half Day On Single Punch": "2"
  };
  Map<String, String> otCalculationList = {
    "OT = Out Time-Shift End Time": "1",
    "OT = Working Hrs-Shift Hrs": "2",
    "OT = Early Coming+Late Departure": "3"
  };
  Map<String, String> workingCalculationList = {
    "Calculate All In Out": "1",
    "Calculate First In Last Out": "2",
    "Calculate First In Last With Out Lunch (Deduct Lunch)": "3"
  };
  Map<String, String> halfDayShiftList = {
    "None": "0",
  };

  /// Lists End Here ///

  // final keyNightShift = GlobalKey<FormState>();
  // final keySinglePunch = GlobalKey<FormState>();
  final TextEditingController shiftNameController = TextEditingController();
  final TextEditingController shiftCodeController = TextEditingController();
  final TextEditingController shiftStartController = TextEditingController();
  final TextEditingController shiftEndController = TextEditingController();
  final TextEditingController durationController = TextEditingController();
  final TextEditingController isNightShiftController = TextEditingController();
  final TextEditingController firstWeeklyOffController =
      TextEditingController();
  final TextEditingController secondWeeklyOffController =
      TextEditingController();
  final TextEditingController secondWOTypeController = TextEditingController();
  final TextEditingController halfDayShiftController = TextEditingController();
  final TextEditingController removePunchController = TextEditingController();
  final TextEditingController earlyHourController = TextEditingController();
  final TextEditingController otAllowController = TextEditingController();
  final TextEditingController presentController = TextEditingController();
  final TextEditingController singlePunchPolicyController =
      TextEditingController();
  final TextEditingController otCalculationController = TextEditingController();
  final TextEditingController workingCalculationController =
      TextEditingController();
  bool isOne = false;
  bool isTwo = false;
  bool isThree = false;
  bool isFour = false;
  bool isFive = false;
  bool isAAA = false;
  bool isLwol = false;
  // String singlePunchPolicyIndex = "";
  // String otCalculationIndex = "";
  // String workingCalculationIndex = "";
  // String halfDayIndex = "";
  String idToEdit = "";

///// functions /////
  void clearAll() {
    isEdit = false;
    shiftCodeController.clear();
    shiftStartController.clear();
    shiftEndController.clear();
    shiftNameController.clear();
    durationController.clear();
    isNightShiftController.clear();
    firstWeeklyOffController.clear();
    secondWeeklyOffController.clear();
    secondWOTypeController.clear();
    halfDayShiftController.clear();
    removePunchController.clear();
    earlyHourController.clear();
    otAllowController.clear();
    presentController.clear();
    singlePunchPolicyController.clear();
    otCalculationController.clear();
    workingCalculationController.clear();

    // singlePunchPolicyIndex = "";
    // otCalculationIndex = "";
    // workingCalculationIndex = "";
    idToEdit = "";
    isOne = false;
    isTwo = false;
    isThree = false;
    isFour = false;
    isFive = false;
    isAAA = false;
    isLwol = false;
  }

  void calculateDuration() {
    final start = shiftStartController.text;
    final end = shiftEndController.text;
    int startMinute = int.parse(start.substring(0, 2));
    int startSecond = int.parse(start.substring(3));
    int endMinute = int.parse(end.substring(0, 2));
    int endSecond = int.parse(end.substring(3));
    Duration duration1 = Duration(minutes: startMinute, seconds: startSecond);
    Duration duration2 = Duration(minutes: endMinute, seconds: endSecond);
    int differenceInSeconds = duration2.inSeconds - duration1.inSeconds;

    int minutes = differenceInSeconds.abs() ~/ 60;
    int seconds = differenceInSeconds.abs() % 60;

    String sign = differenceInSeconds >= 0 ? '' : '';
    durationController.text =
        ' $sign${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    //print(minutes);
    //print(seconds);
    //print(durationController.text);
  }

  void changeSecondWeeklyOffDays(int number) {
    if (number == 1) {
      isOne = !isOne;
    } else if (number == 2) {
      isTwo = !isTwo;
    } else if (number == 3) {
      isThree = !isThree;
    } else if (number == 4) {
      isFour = !isFour;
    } else if (number == 5) {
      isFive = !isFive;
    } else if (number == 6) {
      isAAA = !isAAA;
    } else if (number == 7) {
      isLwol = !isLwol;
    }
  }

  String checkFields() {
    if (shiftNameController.text.trim().isEmpty) {
      return "Please Enter the Shift Name";
    } else if (shiftCodeController.text.trim().isEmpty ||
        shiftCodeController.text.trim().length != 3) {
      return "Enter a valid Shift Code";
    } else if (shiftStartController.text.trim().isEmpty ||
        shiftStartController.text.trim().length != 5) {
      return "Enter a Valid Shift Start Time in MM:SS";
    } else if (shiftEndController.text.trim().isEmpty ||
        shiftEndController.text.trim().length != 5) {
      return "Enter a Valid Shift End Time in MM:SS";
    } else if (isNightShiftController.text.trim().isEmpty) {
      return "Select Whether it's Night Shift or Not";
    } else if (firstWeeklyOffController.text.trim().isEmpty) {
      return "Select the First Weekly Off";
    } else if (secondWeeklyOffController.text.trim().isEmpty) {
      return "Select the Second Weekly Off";
    } else if (secondWOTypeController.text.trim().isEmpty) {
      return "Select the Second Weekly Off Type";
    } else if (removePunchController.text.trim().isEmpty ||
        removePunchController.text.trim().length != 5) {
      return "Enter a Valid Punch Time in MM:SS";
    } else if (earlyHourController.text.trim().isEmpty ||
        earlyHourController.text.trim().length != 5) {
      return "Enter a Valid Max Early Hour Allow in MM:SS";
    } else if (otAllowController.text.trim().isEmpty ||
        otAllowController.text.trim().length != 5) {
      return "Enter a Max OT Allow Time in MM:SS";
    } else if (presentController.text.trim().isEmpty ||
        int.parse(presentController.text.trim()) > 7) {
      return "Enter a Valid Present for Weekly Off";
    } else if (singlePunchPolicyController.text.trim().isEmpty) {
      return "Select the Single Punch Policy";
    } else if (otCalculationController.text.trim().isEmpty) {
      return "Select the OT calculation";
    } else if (workingCalculationController.text.trim().isEmpty) {
      return "Select the Working Calculation";
    } else {
      return "Success";
    }
  }

  void assingValues(dynamic data) {
    clearAll();
    isEdit = true;
    idToEdit = data['ShiftId'].toString();
    shiftCodeController.text = data["ShiftCode"];
    shiftStartController.text =
        data["Starttime"].toString().replaceAll(".", ":");
    shiftEndController.text = data["Endtime"].toString().replaceAll(".", ":");
    shiftNameController.text = data["ShiftCode"];
    durationController.text =
        data["ShiftDuration"].toString().replaceAll(".", ":");
    isNightShiftController.text = data["IsNIghtshift"] ?? "No";
    firstWeeklyOffController.text = data["FirstOffDay"];
    secondWeeklyOffController.text = data["SecondOffDay"];
    secondWOTypeController.text = data["SecondOffDaytype"];
    halfDayShiftController.text = data["HalfDayShiftID"] != null
        ? halfDayShiftList.entries
            .firstWhere(
                (element) => element.value == data["HalfDayShiftID"].toString())
            .key
        : "0";
    removePunchController.text =
        data["DuplidatePunchMin"].toString().replaceAll(".", ":");
    earlyHourController.text =
        data["MaxEarlyComming"].toString().replaceAll(".", ":");
    otAllowController.text =
        data["MaxLateGoing"].toString().replaceAll(".", ":");
    presentController.text = data["MinPresentForWO"].toString().substring(0, 1);
    // singlePunchPolicyIndex = data["absentonsinglePunch"];
    singlePunchPolicyController.text = singlePunchPolicy.entries
        .firstWhere(
          (element) => element.value == data["absentonsinglePunch"].toString(),
        )
        .key;
    // otCalculationIndex = data["OTFormula"].toString();
    otCalculationController.text = otCalculationList.entries
        .firstWhere(
          (element) => element.value == data["OTFormula"].toString(),
        )
        .key;
    // workingCalculationIndex = data["WorkHRCalc"].toString();
    workingCalculationController.text = workingCalculationList.entries
        .firstWhere(
          (element) => element.value == data["WorkHRCalc"].toString(),
        )
        .key;
    isLwol = data["Awaaslal"] == 0 ? false : true;
    isAAA = data["AWAasAAA"] == 0 ? false : true;
    extractOffDays(data["SecondWeekOffDays"]);
  }

  void extractOffDays(String data) {
    final val = data.split(",");
    for (int i = 0; i < val.length; i++) {
      if (val[i] == "1") {
        isOne = true;
      } else if (val[i] == "2") {
        isTwo = true;
      } else if (val[i] == "3") {
        isThree = true;
      } else if (val[i] == "4") {
        isFour = true;
      } else if (val[i] == "5") {
        isFive = true;
      }
    }
  }

  void extractMap(List<dynamic> data) {
    for (int i = 0; i < data.length; i++) {
      halfDayShiftList.addAll(
          {data[i]["ShiftCode"].toString(): data[i]["ShiftId"].toString()});
    }
    //print(halfDayShiftList);
  }
}

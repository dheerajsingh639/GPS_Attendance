import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/leave_master/leave_master_api_modal.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/leave_master/leave_master_delete_model.dart';
import 'package:biometrics/screen/admin/master_screen/data/reporsitory/leave_master_api.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'leave_master_event.dart';
part 'leave_master_state.dart';

class LeaveMasterBloc extends Bloc<LeaveMasterEvent, LeaveMasterState> {
  LeaveMasterBloc() : super(LeaeveMasterInitialState()) {
    on<LeaveMasterGetAllLeaveEvent>(
      (event, emit) async {
        emit(LeaveMasterGettingLeaveState());
        final result = await LeaveMasterApi.getAllLeave();
        if (result.runtimeType == String) {
          emit(LeaveMasterGotLeaveErrorState(msg: result));
        } else if (result == null) {
          emit(LeaveMasterGotLeaveErrorState(msg: "Error While Getting Data"));
        } else {
          leaveList = result;
          emit(LeaveMasterGotLeaveSuccessState());
        }
      },
    );
    on<LeaveMasterClearVariableEvent>(
      (event, emit) async {
        clearAll();
        emit(LeaveMasterClearVariableState());
      },
    );
    on<LeaveMasterCheckBoxChangedEvent>(
      (event, emit) {
        checkBoxValueChanger(event.number);
        emit(LeaveMasterCheckBoxChangedState());
      },
    );

    on<LeaveMasterSaveClickedEvent>(
      (event, emit) async {
        final checkField = checkFields();
        if (checkField == "Success") {
          emit(LeaveMasterSavingState());
          final obj = LeaveMasterApiModal(
              loginName: AppConstants.employeeLoginName.toString(),
              employeeCode: AppConstants.employeeCode.toString(),
              id: idToEdit,
              leaveCode: leaveCodeController.text.trim(),
              leaveName: leaveNameController.text.trim(),
              weekOff: isWeeklyOff ? "1" : "0",
              isHoliday: isHolidayInclude ? "1" : "0",
              isPaid: isPaidLeave ? "1" : "0",
              accrualType: leaveTypeController.text,
              isAccrual: isCarryForward ? "1" : "0");
          final result = isEdit
              ? await LeaveMasterApi.updateLeave(obj)
              : await LeaveMasterApi.insertLeave(obj);
          if (result.runtimeType == String) {
            emit(LeaveMasterSaveErrorState(msg: result));
          } else {
            if (result) {
              emit(LeaveMasterSaveSuccessState(
                  msg: "Leave ${isEdit ? "Updated" : 'Added'} SuccessFully"));
              add(LeaveMasterGetAllLeaveEvent());
              add(LeaveMasterClearVariableEvent());
            } else {
              emit(LeaveMasterSaveErrorState(
                  msg: "Error While ${isEdit ? "Edting" : "Adding"} Leave"));
            }
          }
        } else {
          emit(LeaveMasterFieldErrorState(msg: checkField));
        }
      },
    );

    on<LeaveMasterEditClickedEvent>(
      (event, emit) {
        assingValues(event.data);
        emit(LeaveMasterEditClickedState());
      },
    );
    on<LeaveMasterDeleteClickedEvent>(
      (event, emit) async {
        final obj = LeaveMasterDeleteModel(
            loginName: AppConstants.employeeLoginName.toString(),
            employeeCode: AppConstants.employeeCode.toString(),
            id: event.id.toString());
        final result = await LeaveMasterApi.deleteLeave(obj);
        if (result.runtimeType == String) {
          emit(LeaveMasterDeleteErrorState(msg: result));
        } else {
          if (result) {
            emit(LeaveMasterDeleteSuccessState());
            add(LeaveMasterGetAllLeaveEvent());
          } else {
            emit(
                LeaveMasterDeleteErrorState(msg: "Error while Deleting Leave"));
          }
        }
      },
    );
  }

  ////////// variable /////////////////
  List<dynamic>? leaveList;
  List<String> leaveTypes = ["Monthly", "Yearly"];

  bool isEdit = false;
  String idToEdit = "";
  final TextEditingController leaveNameController = TextEditingController();
  final TextEditingController leaveCodeController = TextEditingController();
  final TextEditingController leaveTypeController = TextEditingController();
  bool isWeeklyOff = false;
  bool isHolidayInclude = false;
  bool isPaidLeave = false;
  bool isCarryForward = false;

/////////// functions /////////////////
  void clearAll() {
    isEdit = false;
    idToEdit = "";
    leaveNameController.clear();
    leaveCodeController.clear();
    leaveTypeController.clear();
    isWeeklyOff = false;
    isHolidayInclude = false;
    isPaidLeave = false;
    isCarryForward = false;
  }

  void checkBoxValueChanger(int number) {
    if (number == 1) {
      isWeeklyOff = !isWeeklyOff;
    } else if (number == 2) {
      isHolidayInclude = !isHolidayInclude;
    } else if (number == 3) {
      isPaidLeave = !isPaidLeave;
    } else if (number == 4) {
      isCarryForward = !isCarryForward;
    }
  }

  String checkFields() {
    if (leaveCodeController.text.trim().isEmpty) {
      return "Please enter the leave code";
    } else if (leaveNameController.text.trim().isEmpty) {
      return "Please Enter the Leave Name";
    } else if (leaveTypeController.text.trim().isEmpty) {
      return "Please Select the Leave trpe";
    }
    return "Success";
  }

  void assingValues(dynamic data) {
    isEdit = true;
    idToEdit = data["LeaveTypeID"].toString();
    leaveCodeController.text = data["LtypeCode"];
    leaveNameController.text = data["LTypeName"];
    isWeeklyOff = (data["WeekOFF"]);
    isHolidayInclude = (data["Holiday"]);
    isCarryForward = (data["isAccrual"]);
    isPaidLeave = (data["Paid"]);
    leaveTypeController.text = data["AccrualType"];
  }
}

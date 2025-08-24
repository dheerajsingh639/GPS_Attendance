import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/leave_screen/data/model/admin_leave_handel_api_model.dart';
import 'package:biometrics/screen/admin/leave_screen/data/repository/admin_leave_Api.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/employee_leave_modal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'admin_leave_event.dart';
part 'admin_leave_state.dart';

class AdminLeaveBloc extends Bloc<AdminLeaveEvent, AdminLeaveState> {
  AdminLeaveBloc() : super(AdminLeaveInitialState()) {
    on<AdminGetAllLeaveEvent>((event, emit) async {
      emit(AdminLeaveLoadingState());
      tempLeaveList.clear();
      searchController.clear();
      final result = await AdminLeaveApi.getAllLeave(event.type == 0
          ? ""
          : event.type == 1
              ? "Approved"
              : "UnApproved");
      if (result.runtimeType == String) {
        emit(AdminLeaveLoadedErrorState(msg: result));
      } else {
        leaveList = result;
        tempLeaveList.addAll(result);
        emit(AdminLeaveLoadedState());
      }
    });
    on<AdminLeaveTabIndexChangedEvent>(
      (event, emit) {
        tabBarIndex = event.index;
        emit(AdminLeaveTabIndexChangedState());
        add(AdminGetAllLeaveEvent(type: event.index));
      },
    );
    on<AdminLeaveSearchEvent>(
      (event, emit) {
        onSearch();
        emit(AdminLeaveSearchState());
      },
    );
    on<AdminHandleLeaveEvent>(
      (event, emit) async {
        final obj = AdminLeaveHandelApiModel(
            loginName: AppConstants.employeeLoginName.toString(),
            employeeCode: AppConstants.employeeCode.toString(),
            id: event.id,
            status: event.num);
        final result = await AdminLeaveApi.handleLeave(obj);
        if (result == "Delete") {
          emit(AdminHandleLeaveState(msg: "Leave Deleted SuccessFully"));
          add(AdminGetAllLeaveEvent(type: tabBarIndex));
        } else if (result == "UnApproved") {
          emit(AdminHandleLeaveState(msg: "Leave Rejected SuccessFully"));
          add(AdminGetAllLeaveEvent(type: tabBarIndex));
        } else if (result == "Approved") {
          emit(AdminHandleLeaveState(msg: "Leave Approved SuccessFully"));
          add(AdminGetAllLeaveEvent(type: tabBarIndex));
        } else {
          emit(AdminHandleLeaveErrorState(msg: result));
        }
      },
    );
    on<AdminLeaveGetAllEmployeeEvent>(
      (event, emit) async {
        final result = await AdminLeaveApi.getAllEmployees();

        if (result.runtimeType == String) {
          emit(AdminLeaveGotAllEmployeeErrorState(msg: result));
        } else {
          employeeList = result;
          emit(AdminLeaveGotAllEmployeeSuccessState());
        }
      },
    );
    on<AdminLeaveGetAllLeaveTypeEvent>(
      (event, emit) async {
        add(AdminLeaveClearVariableEvent());
        emit(AdminLeaveGettingAllLeaveTypeState());
        final result = await AdminLeaveApi.getLeaveCode();
        if (result.runtimeType == String) {
          emit(AdminLeaveGotAllLeaveTypeErrorState(msg: result));
        } else {
          leaveTypeList = result;
          emit(AdminLeaveGotAllLeaveTypeSuccessState());
        }
      },
    );
    on<AdminLeaveDateAssingEvent>((event, emit) async {
      final date = event.date;
      if (event.num == 1) {
        fromDateController.text = "${date.year}-${date.month}-${date.day}";
      } else {
        toDateController.text = "${date.year}-${date.month}-${date.day}";
      }
      emit(AdminLeaveDateAssingState());
    });
    on<AdminLeaveApplyLeaveEvent>((event, emit) async {
      emit(AdminLeaveApplyingState());
      final checkField = checkFields();

      if (checkField == "Success") {
        final obj = EmployeeLeaveModal(
            loginName: AppConstants.employeeLoginName.toString(),
            username: findEmployee(),
            leaveCode: leaveController.text,
            leaveDuration: leaveDurationController.text,
            fromDate: fromDateController.text,
            toDate: toDateController.text,
            reason: reasonController.text.trim());
        final result = await AdminLeaveApi.applyLeaveEmployee(obj);
        if (result.runtimeType == String) {
          emit(AdminLeaveApplyLeaveErrorState(msg: result));
          add(AdminGetAllLeaveEvent(type: 0));
        } else {
          emit(AdminLeaveApplyLeaveSuccessState(
              msg: "Leave Applied SuccessFully"));
          add(AdminLeaveClearVariableEvent());
          add(AdminGetAllLeaveEvent(type: 0));
        }
      } else {
        emit(AdminLeaveFieldErrorState(msg: checkField));
      }
    });
    on<AdminLeaveClearVariableEvent>(
      (event, emit) {
        clearAll();
        emit(AdminLeaveClearVariableState());
      },
    );
  }
  List<dynamic> leaveList = [];
  List<dynamic> tempLeaveList = [];
  List<dynamic> employeeList = [];
  List<dynamic> leaveTypeList = [];
  List<dynamic> leaveDurationTypeList = ["Full Day", "Half Day", "Quarter", "Three Fourth"];
  List<dynamic> tabBarTitle = ["All", "Approved", "UnApproved"];
  final TextEditingController searchController = TextEditingController();
  final TextEditingController employeeNameController = TextEditingController();
  final TextEditingController leaveController = TextEditingController();
  final TextEditingController leaveDurationController = TextEditingController();
  final TextEditingController fromDateController = TextEditingController();
  final TextEditingController toDateController = TextEditingController();
  final TextEditingController reasonController = TextEditingController();
  final String searchHint = "Search Employees";
  int tabBarIndex = 0;

  ///Functions///////
  onSearch() {
    leaveList.clear();
    for (int i = 0; i < tempLeaveList.length; i++) {
      if (tempLeaveList[i]["EmpName"]
          .toLowerCase()
          .contains(searchController.text.trim().toLowerCase())) {
        leaveList.add(tempLeaveList[i]);
      }
    }
  }

  String checkFields() {
    if (employeeNameController.text.trim().isEmpty) {
      return "Please select a Employee";
    } else if (leaveController.text.trim().isEmpty) {
      return "Please Select a Leave type ";
    } else if (leaveDurationController.text.trim().isEmpty) {
      return "Please Select a Leave Duration ";
    } else if (fromDateController.text.trim().isEmpty) {
      return "Please Select A from date";
    } else if (toDateController.text.trim().isEmpty) {
      return "Please Select a To date ";
    } else if (reasonController.text.trim().isEmpty) {
      return "Please Enter the reason ";
    } else {
      return "Success";
    }
  }

  findEmployee() {
    for (int i = 0; i < employeeList.length; i++) {
      if (employeeList[i]["EmpName"] == employeeNameController.text) {
        return employeeList[i]["EmpCode"].toString();
      }
    }
  }

  clearAll() {
    searchController.clear();
    employeeNameController.clear();
    leaveController.clear();
    leaveDurationController.clear();
    fromDateController.clear();
    toDateController.clear();
    reasonController.clear();
  }
}

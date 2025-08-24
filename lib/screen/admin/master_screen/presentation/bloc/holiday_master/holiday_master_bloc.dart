import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/holiday_master/holiday_master_api_modal.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/holiday_master/holiday_master_delete_api_modal.dart';
import 'package:biometrics/screen/admin/master_screen/data/reporsitory/holiday_master_api.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'holiday_master_event.dart';
part 'holiday_master_state.dart';

class HolidayMasterBloc extends Bloc<HolidayMasterEvent, HolidayMasterState> {
  HolidayMasterBloc() : super(HolidayMasterInitialState()) {
    on<HolidayMasterGetAllHolidayEvent>((event, emit) async {
      emit(HolidayMasterGettingHolidayState());
      final res = await HolidayMasterApi.getAllHoliday();
      final emp = await HolidayMasterApi.getAllEmployee();
      if (res.runtimeType == String) {
        emit(HolidayMasterGotHolidayErrorState(msg: res));
      } else if (res == null) {
        emit(HolidayMasterGotHolidayErrorState(
            msg: "Error while Getting Holiday"));
      } else {
        holidayList = res;
        emit(HolidayMasterGotHolidaySuccessState());
      }
      if (emp.runtimeType == String) {
        emit(HolidayMasterGotEmployeeErrorState(msg: res));
      } else if (emp == null) {
        emit(HolidayMasterGotEmployeeErrorState(
            msg: "Error while Getting Holiday"));
      } else {
        employeeList = emp;
        emit(HolidayMasterGotEmployeeSuccessState());
      }
    });
    on<HolidayMasterVariableClearedEvent>(
      (event, emit) {
        clearAll();
        emit(HolidayMasterVariableClearedState());
      },
    );
    on<HolidayMasterDateSelectedEvent>(
      (event, emit) {
        dateSelectedController.text =
            "${event.date.day}-${event.date.month}-${event.date.year}";
        dateSelected =
            "${event.date.month}-${event.date.day}-${event.date.year}";
        emit(HolidayMasterDateSelectedState());
      },
    );
    // on<HolidayMasterEmployeeSelectedEvent>(
    //   (event, emit) {
    //     if (!selectedEmployeeList.contains(event.data)) {
    //       toGetEmployeeId(event.data, true);
    //     }
    //     emit(HolidayMasterEmployeeSelectedState());
    //   },
    // );
    on<HolidayMasterEmployeesSelectedEvent>(
      (event, emit) {
        //print("ithan varnath in employeeselected ${event.data}");
        stringToList(event.data);
        emit(HolidayMasterEmployeeSelectedState());
      },
    );
    on<HolidayMasterSaveClickedEvent>(
      (event, emit) async {
        final checkFieldResult = checkFields();
        if (checkFieldResult == "Success") {
          emit(HolidayMasterSavingState());
          final obj = HolidayMasterApiModal(
              loginName: AppConstants.employeeLoginName.toString(),
              employeeCode: AppConstants.employeeCode.toString(),
              id: idToEdit,
              employeeId: listToString(),
              holidayName: holidayNameController.text.trim(),
              dateSelected: dateSelected.trim(),
              description: descriptionController.text.trim());
          final res = isEdit
              ? await HolidayMasterApi.updateHoliday(obj)
              : await HolidayMasterApi.insertHoliday(obj);
          if (res.runtimeType == String) {
            emit(HolidayMasterSaveErrorState(msg: res));
          } else {
            emit(HolidayMasterSaveSuccessState(
                msg: "Holiday ${isEdit ? "Updated" : "Saved"} SuccessFully"));
            add(HolidayMasterVariableClearedEvent());
            add(HolidayMasterGetAllHolidayEvent());
          }
        } else {
          emit(HolidayMasterFieldErrorState(msg: checkFieldResult));
        }
      },
    );
    on<HolidayMasterEditClickedEvent>(
      (event, emit) async {
        scrollController.animateTo(0,
            duration: const Duration(milliseconds: 500), curve: Curves.ease);
        await assingValues(event.data);
        emit(HolidayMasterEditClickedState());
      },
    );
    on<HolidayMasterDeleteClickedEvent>(
      (event, emit) async {
        final obj = HolidayMasterDeleteApiModal(
            loginName: AppConstants.employeeLoginName.toString(),
            employeeCode: AppConstants.employeeCode.toString(),
            id: event.id.toString());
        final res = await HolidayMasterApi.deleteHoliday(obj);
        if (res.runtimeType == String) {
          emit(HolidayMasterDeleteErrorState(msg: res));
        } else {
          clearAll();
          emit(HolidayMasterDeleteSuccessState());
          add(HolidayMasterGetAllHolidayEvent());
        }
      },
    );
  }

  //// varibales////
  List<dynamic>? holidayList = [];
  List<dynamic>? employeeList = [];
  List<String> selectedEmployeeList = [];
  List<String> selectedEmployeeListId = [];
  final GlobalKey<DropdownSearchState> key = GlobalKey<DropdownSearchState>();

  bool isEdit = false;
  String idToEdit = "";
  String dateSelected = "";
  final ScrollController scrollController = ScrollController();
  final TextEditingController employeeIdController = TextEditingController();
  final TextEditingController holidayNameController = TextEditingController();
  final TextEditingController dateSelectedController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

////// functions ///////

  String checkFields() {
    if (selectedEmployeeList.isEmpty) {
      return "Please Select atleast one Employee id";
    } else if (holidayNameController.text.trim().isEmpty) {
      return "Please Enter the Holiday Name";
    } else if (dateSelectedController.text.trim().isEmpty) {
      return "Please Select Date";
    } else if (descriptionController.text.trim().isEmpty) {
      return "Please enter a Description";
    } else {
      return "Success";
    }
  }

  void clearAll() {
    isEdit = false;
    idToEdit = "";
    dateSelected = "";
    employeeIdController.clear();
    holidayNameController.clear();
    dateSelectedController.clear();
    descriptionController.clear();
    selectedEmployeeList.clear();
    selectedEmployeeList.clear();
    selectedEmployeeListId.clear();
    key.currentState?.clear();
  }

  Future<void> assingValues(dynamic data) async {
    selectedEmployeeList.clear();
    selectedEmployeeListId.clear();
    isEdit = true;
    idToEdit = data["HolidayID"].toString();
    assingSelectedEmployees(
      data["empid"],
    );
    key.currentState!.changeSelectedItems(selectedEmployeeList);
    holidayNameController.text = data["HolidayName"];
    dateSelectedController.text = dateChanger(data["HolidayDate"]);
  }

  String dateChanger(String date) {
    final data = date.split("/");
    dateSelected = "${data[1]}-${data[0]}-${data[2]}";
    return "${data[0]}-${data[1]}-${data[2]}";
  }

  void stringToList(List<String> arr) {
    selectedEmployeeList = [];
    selectedEmployeeListId = [];
    for (int i = 0; i < arr.length; i++) {
      toGetEmployeeId(arr[i], true);
    }
  }

  String listToString() {
    String ret = '';
    for (int i = 0; i < selectedEmployeeListId.length; i++) {
      ret += "${selectedEmployeeListId[i]},";
    }
    //print("employee id=${ret.substring(0, ret.length - 1)}");
    return ret.substring(0, ret.length - 1);
  }

  assingSelectedEmployees(String id) {
    final splitedString = id.split(",");
    for (int i = 0; i < splitedString.length; i++) {
      toGetEmployeeId(splitedString[i], false);
    }
  }

  toGetEmployeeId(String data, bool isByName) {
    for (int j = 0; j < employeeList!.length; j++) {
      if (employeeList![j]["empname"] == data && isByName) {
        selectedEmployeeListId.add(employeeList![j]["EmpId"].toString());
        selectedEmployeeList.add(employeeList![j]["empname"].toString());
        return;
      } else if (employeeList![j]["EmpId"].toString() == data && !isByName) {
        selectedEmployeeListId.add(employeeList![j]["EmpId"].toString());
        selectedEmployeeList.add(employeeList![j]["empname"].toString());
        // //print("keri kainj $selectedEmployeeList");        //print("keri kainj $selectedEmployeeListId");
        return;
      }
    }
  }
}

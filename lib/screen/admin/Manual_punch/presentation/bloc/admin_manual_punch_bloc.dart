import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/Manual_punch/data/model/admin_manual_punch_insert_model.dart';
import 'package:biometrics/screen/admin/Manual_punch/data/respository/admin_manual_punch_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'admin_manual_punch_event.dart';
part 'admin_manual_punch_state.dart';

class AdminManualPunchBloc
    extends Bloc<AdminManualPunchEvent, AdminManualPunchState> {
  AdminManualPunchBloc() : super(AdminManualPunchInitialState()) {
    on<AdminManualPunchGetAllEmployeesEvent>((event, emit) async {
      emit(AdminManualPunchGettingAllEmployeesState());
      final result = await AdminManualPunchApi.getAllEmployees();
      if (result.runtimeType == String) {
        emit(AdminManualPunchGotAllEmployeesErrorState(msg: result));
      } else {
        tempEmployeeList.clear();
        employeeList = result;
        tempEmployeeList.addAll(result);
        emit(AdminManualPunchGotAllEmployeesSuccessState());
      }
    });
    on<AdminManualPunchInsertPunchEvent>((event, emit) {
      cleaAll();
      employeeIdCotroller.text = event.data["EmpName"];
      idtoEdit = event.data["empid"];
      emit(AdminManualPunchInsertPunchState());
    });
    on<AdminManualPunchInsertPunchDateClickedEvent>((event, emit) {
      dateSelectedCotroller.text =
          "${event.date.year}-${event.date.month}-${event.date.day}";
      emit(AdminManualPunchInsertPunchState());
    });
    on<AdminManualPunchInsertPunchTimeClickedEvent>((event, emit) {
      event.num == 1
          ? timeInController.text = event.time
          : timeOutController.text = event.time;
      emit(AdminManualPunchInsertPunchState());
    });
    on<AdminManualPunchInsertPunchClickedEvent>((event, emit) async {
      final checkField = checkFeilds();
      if (checkField == "Success") {
        emit(AdminManualPunchPunchSavingState());

        final obj = AdminManualPunchInsertModel(
            loginName: AppConstants.employeeLoginName.toString(),
            employeeCode: AppConstants.employeeCode.toString(),
            id: idtoEdit.toString(),
            date: dateSelectedCotroller.text,
            inTime: timeInController.text,
            outTime: timeOutController.text);
        final result = await AdminManualPunchApi.manualPunchEmployee(obj);
        if (result.runtimeType == String) {
          emit(AdminManualPunchPunchSaveErrorState(msg: result));
        } else {
          cleaAll();
          emit(AdminManualPunchPunchSaveSuccessState());
        }
      } else {
        emit(AdminManualPunchPunchFieldErrorState(msg: checkField));
      }
    });
    on<AdminManualPunchSearchEvent>(
      (event, emit) {
        search();
        emit(AdminManualPunchSearchState());
      },
    );
  }
  List<dynamic> employeeList = [];
  List<dynamic> tempEmployeeList = [];
  int? idtoEdit;
  final TextEditingController employeeIdCotroller = TextEditingController();
  final TextEditingController dateSelectedCotroller = TextEditingController();
  final TextEditingController timeInController = TextEditingController();
  final TextEditingController timeOutController = TextEditingController();
  final TextEditingController searchController = TextEditingController();
  String checkFeilds() {
    if (dateSelectedCotroller.text.isEmpty) {
      return "Please Select a Date";
    } else if (timeInController.text.isEmpty &&
        timeOutController.text.isEmpty) {
      return "Please select in or out Time";
    } else {
      return "Success";
    }
  }


  void search() {
    employeeList.clear();

    final query = searchController.text.trim().toLowerCase();

    for (final emp in tempEmployeeList) {
      final name = (emp["EmpName"] ?? "").toString().toLowerCase();
      final code = (emp["EmpCode"] ?? "").toString().toLowerCase();

      if (name.contains(query) || code.contains(query)) {
        employeeList.add(emp);
      }
    }
  }


  void cleaAll() {
    idtoEdit = null;
    employeeIdCotroller.clear();
    dateSelectedCotroller.clear();
    timeInController.clear();
    timeOutController.clear();
    searchController.clear();
  }
}

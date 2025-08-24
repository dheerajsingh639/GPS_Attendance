import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/department_master/department_master_api_model.dart';
import 'package:biometrics/screen/admin/master_screen/data/reporsitory/department_master_api.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/department_master/department_master_event.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/department_master/department_master_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DepartmentMasterBloc
    extends Bloc<DepartmentMasterEvent, DepartmentMasterState> {
  DepartmentMasterBloc() : super(DepartmentMasterInitialState()) {
    on<GetAllDepartmentMasterEvent>(
      (event, emit) async {
        emit(LoadingAllDepartmentMasterState());
        try {
          deptList = await DepartmentMasterApi.getAllDepartment();
          emit(GotAllDepartmentMasterState());
        } catch (e) {
          emit(GotAllDepartmentMasterErrorState(
              msg: "Error while Getting Department"));
        }
      },
    );
    on<DepartmentMasterResetEvent>(
      (event, emit) {
        deptNameController.clear();
        deptDescriptionController.clear();
        editId = -1;
        isEdit = false;
        emit(DepartmentMasterResetedState());
      },
    );
    on<DepartmentMasterEditClickedEvent>(
      (event, emit) {
        deptNameController.text = event.data["Dept_Name"];
        deptDescriptionController.text = event.data["Dept_Description"];
        editId = event.data["DeptId"];
        isEdit = true;
        emit(DepartmentMasterEditClickedState());
      },
    );
    on<DepartmentMasterSaveClickedEvent>(
      (event, emit) async {
        if (deptDescriptionController.text.trim().isEmpty &&
            deptNameController.text.trim().isEmpty) {
          emit(DepartmentMasterSaveErrorState(msg: "please enter the details"));
        } else if (deptNameController.text.trim().isEmpty) {
          emit(DepartmentMasterSaveErrorState(
              msg: "please enter the Department Name"));
        } else if (deptDescriptionController.text.trim().isEmpty) {
          emit(DepartmentMasterSaveErrorState(
              msg: "please enter the Department Description"));
        } else {
          emit(SavingDepartmentMasterState());
          final obj = DepartmentMasterApiModel(
              loginName: AppConstants.employeeLoginName!,
              employeeCode: AppConstants.employeeCode!,
              deptName: deptNameController.text.trim(),
              deptDescription: deptDescriptionController.text.trim());
          final result = await DepartmentMasterApi.insertDepartment(obj);
          if (result) {
            emit(DepartmentMasterSaveSuccessState());
            add(DepartmentMasterResetEvent());
            add(GetAllDepartmentMasterEvent());
          } else {
            emit(DepartmentMasterSaveErrorState(
                msg: "Error while saving Department"));
          }
        }
      },
    );
    on<DepartmentMasterUpdateClickedEvent>(
      (event, emit) async {
        if (deptDescriptionController.text.trim().isEmpty &&
            deptNameController.text.trim().isEmpty) {
          emit(DepartmentMasterSaveErrorState(msg: "please enter the details"));
        } else if (deptNameController.text.trim().isEmpty) {
          emit(DepartmentMasterSaveErrorState(
              msg: "please enter the Department Name"));
        } else if (deptDescriptionController.text.trim().isEmpty) {
          emit(DepartmentMasterSaveErrorState(
              msg: "please enter the Department Description"));
        } else {
          emit(SavingDepartmentMasterState());
          final obj = DepartmentMasterApiModel(
              loginName: AppConstants.employeeLoginName!,
              employeeCode: AppConstants.employeeCode!,
              id: editId,
              deptName: deptNameController.text.trim(),
              deptDescription: deptDescriptionController.text.trim());
          final result = await DepartmentMasterApi.updateDepartment(obj);
          if (result) {
            emit(DepartmentMasterSaveSuccessState());
            add(DepartmentMasterResetEvent());
            add(GetAllDepartmentMasterEvent());
          } else {
            emit(DepartmentMasterSaveErrorState(
                msg: "Error while updating Department"));
          }
        }
      },
    );
    on<DepartmentMasterDeleteClickedEvent>(
      (event, emit) async {
        final bool result =
            await DepartmentMasterApi.deleteDepartment(event.id);
        if (result) {
          emit(DepartmentMasterDeleteSuccessState());
          add(DepartmentMasterResetEvent());
          add(GetAllDepartmentMasterEvent());
        } else {
          emit(DepartmentMasterDeleteErrorState());
        }
      },
    );
  }

  //// Variables ////
  List<dynamic> deptList = [];
  int selectedIndex = 0;
  int editId = -1;
  bool isEdit = false;
  TextEditingController deptNameController = TextEditingController();
  TextEditingController deptDescriptionController = TextEditingController();
}

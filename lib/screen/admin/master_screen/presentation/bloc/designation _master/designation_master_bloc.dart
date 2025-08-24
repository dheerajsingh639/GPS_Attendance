import 'package:biometrics/screen/admin/master_screen/data/reporsitory/designation_master_api.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/designation%20_master/designation_master_event.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/designation%20_master/designation_master_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DesignationMasterBloc
    extends Bloc<DesignationMasterEvent, DesignationMasterState> {
  DesignationMasterBloc() : super(DesignationMasterInitalState()) {
    on<DesignationMasterGetAllEvent>(
      (event, emit) async {
        emit(DesignationMasterGettingAllState());
        designationList = await DesignationMasterApi.getAllDesignation();
        if (designationList.isNotEmpty) {
          emit(DesignationMasterGotAllState());
        } else {
          emit(DesignationMasterGotAllErrorState());
        }
      },
    );

    on<DesignationMasterSaveClickedEvent>(
      (event, emit) async {
        if (designationController.text.trim().isEmpty) {
          emit(DesignationMasterFieldErrorState());
        } else {
          emit(DesignationMasterSavingState());
          final result = isEdit
              ? await DesignationMasterApi.updateDepartment(
                  id: idToEdit,
                  designation: designationController.text.trim(),
                  description: designationDescriptionController.text.trim())
              : await DesignationMasterApi.insertDepartment(
                  designationController.text.trim());
          if (result) {
            emit(DesignationMasterSaveSuccessState(
                msg: isEdit
                    ? "Designation Updated Succesfully"
                    : "New Designation Added"));
            add(DesignationMasterGetAllEvent());
            add(DesignationMasterClearVariableEvent());
          } else {
            emit(DesignationMasterSaveErrorState());
          }
        }
      },
    );
    on<DesignationMasterEditClickedEvent>(
      (event, emit) {
        designationController.text = event.data["Desig_Name"];
        designationDescriptionController.text =
            event.data["Desig_Description"] ?? "";
        idToEdit = event.data["DesigId"];
        isEdit = true;
        emit(DesignationMasterEditClickedState());
      },
    );

    on<DesignationMasterClearVariableEvent>(
      (event, emit) {
        designationController.clear();
        selectedIndex = null;
        idToEdit = -1;
        isEdit = false;
        emit(DesignationMasterVariableClearedState());
      },
    );
    on<DesignationMasterDeleteClickedEvent>(
      (event, emit) async {
        final result = await DesignationMasterApi.deleteDepartment(event.id);
        if (result) {
          emit(DesignationMasterDeleteSuccessState());
          add(DesignationMasterGetAllEvent());
          add(DesignationMasterClearVariableEvent());
        } else {
          emit(DesignationMasterDeleteErrorState());
        }
      },
    );
  }

  ///// Variables /////

  TextEditingController designationController = TextEditingController();
  TextEditingController designationDescriptionController =
      TextEditingController();
  List<dynamic> designationList = [];
  int? selectedIndex;
  bool isEdit = false;
  int idToEdit = -1;
}

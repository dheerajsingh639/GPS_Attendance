import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_punch/data/model/admin_gps_punch_modal.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_punch/data/repository/admin_gps_punch_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'admin_gps_punch_event.dart';
part 'admin_gps_punch_state.dart';

class AdminGpsPunchBloc extends Bloc<AdminGpsPunchEvent, AdminGpsPunchState> {
  AdminGpsPunchBloc() : super(AdminGpsPunchInitialState()) {
    on<AdminGpsPunchDateSelectedEvent>(
          (event, emit) {
        tempDate = event.date;
        selectedDateController.text =
        "${tempDate?.year}-${tempDate?.month}-${tempDate?.day}";
        emit(AdminGpsPunchDateSelectedState());
      },
    );
    on<AdminGpsPunchGetClickedEvent>(
          (event, emit) {
        if (selectedDateController.text.isEmpty) {
          emit(AdminGpsPunchGetClickedFieldErrorState());
        } else {
          add(AdminGpsPunchGetAllEvent());
          clearAll();
          emit(AdminGpsPunchGetClickedState());
        }
      },
    );
    on<AdminGpsPunchGetAllEvent>((event, emit) async {
      emit(AdminGpsPunchGettingAllState());
      gpsPunchList.clear();
      tempGpsPunchList.clear();
      final obj = AdminGpsPunchModal(
          loginName: AppConstants.employeeLoginName.toString(),
          employeeCode: AppConstants.employeeCode.toString(),
          entryDate: "${tempDate?.year}-${tempDate?.month}-${tempDate?.day}");
      final result = await AdminGpsPunchApi.getAllGpsPunch(obj);
      if (result.runtimeType == String) {
        emit(AdminGpsPunchGotAllErrorState(msg: result));
      } else {
        gpsPunchList = result;
        tempGpsPunchList.addAll(result);
        emit(AdminGpsPunchGotAllState());
      }
    });
    on<AdminGpsPunchSearchEvent>(
          (event, emit) {
        search();
        emit(AdminGpsPunchSearchState());
      },
    );
    on<AdminGpsPunchDateIncrementEvent>(
          (event, emit) {
        tempDate = tempDate?.add(const Duration(days: 1));
        emit(AdminGpsPunchDateChangedState());
        add(AdminGpsPunchGetAllEvent());
      },
    );
    on<AdminGpsPunchDateDecrementEvent>(
          (event, emit) {
        tempDate = tempDate?.subtract(const Duration(days: 1));
        emit(AdminGpsPunchDateChangedState());
        add(AdminGpsPunchGetAllEvent());
      },
    );
    on<AdminGpsPunchHandlePunchEvent>(
          (event, emit) async {
        final obj = AdminGpsPunchModal(
            loginName: AppConstants.employeeLoginName.toString(),
            employeeCode: AppConstants.employeeCode.toString(),
            punchId: event.id.toString(),
            status: event.isApproved ? 1 : 0);
        final result = await AdminGpsPunchApi.handleGpsPunch(obj);
        if (result.runtimeType == String) {
          emit(AdminGpsPunchHandlePunchErrorState(msg: result));
        } else {
          if (event.isApproved) {
            emit(AdminGpsPunchApprovedPunchState());
          } else {
            emit(AdminGpsPunchRejectedPunchState());
          }
          add(AdminGpsPunchGetAllEvent());
        }
      },
    );
  }

  DateTime? tempDate;
  TextEditingController selectedDateController = TextEditingController();
  TextEditingController searchController = TextEditingController();
  List<dynamic> gpsPunchList = [];
  List<dynamic> tempGpsPunchList = [];

  void clearAll() {
    selectedDateController.clear();
  }

  /// functions /////
  void search() {
    gpsPunchList.clear();
    final query = searchController.text.toLowerCase().trim();

    for (int i = 0; i < tempGpsPunchList.length; i++) {
      final name = tempGpsPunchList[i]["empname"].toString().toLowerCase();
      final code = tempGpsPunchList[i]["empcode"].toString().toLowerCase();

      if (name.contains(query) || code.contains(query)) {
        gpsPunchList.add(tempGpsPunchList[i]);
      }
    }
  }

}

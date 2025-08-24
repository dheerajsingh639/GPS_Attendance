import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_daily_report/data/model/admin_daily_report_api_modal.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_salary_report/data/model/admin_salary_report_modal.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_salary_report/data/repository/admin_salary_report_api.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_salary_report/presentation/bloc/admin_salary_report_state.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_salary_report/presentation/bloc/admin_salary_report_event.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminSalaryReportBloc
    extends Bloc<AdminSalaryReportEvent, AdminSalaryReportState> {
  AdminSalaryReportBloc() : super(AdminSalaryReportInitialState()) {
    on<AdminSalaryReportDatePickedEvent>(
      (event, emit) {
        tempDate = event.pickedDate;
        isSelected = true;
        selectedMonthIndex = tempDate!.month;
        selectedYearIndex = tempDate!.year;
        selectedDateController.text = tempDate.toString().substring(0, 11);
        emit(AdminSalaryReportDatePickedState());
      },
    );

    on<GetAdminSalaryReportEvent>(
      (event, emit) async {
        emit(LoadingAdminSalaryReportState());
        try {
          tempList.clear();
          reportList.clear();
          selectedDateController.clear();
          searchController.clear();
          selectedMonth = DateFormat('MMMM-yyyy')
              .format(DateTime(selectedYearIndex, selectedMonthIndex))
              .toString();
          final obj = AdminDailyReportApiModal(
              coorperateId: AppConstants.employeeLoginName!,
              userName: AppConstants.employeeCode!,
              date:
                  "${DateFormat('yyyy-MM').format(DateTime(selectedYearIndex, selectedMonthIndex)).toString()}-01");
          reportList = await AdminSalaryReportApi.getSalaryReport(obj);
          tempList.addAll(reportList);
          isSelected = false;
          emit(GotAdminSalaryReportState());
        } catch (e) {
          emit(GotAdminSalaryReportErrorState(msg: e.toString()));
        }
      },
    );

    on<AdminSalaryReportMonthIncrementEvent>(
      (event, emit) {
        selectedMonthIndex++;
        searchController.clear();
        add(GetAdminSalaryReportEvent());
        emit(AdminSalaryReportMonthChangedState());
      },
    );
    on<AdminSalaryReportMonthDecrementEvent>(
      (event, emit) {
        selectedMonthIndex--;
        searchController.clear();
        add(GetAdminSalaryReportEvent());
        emit(AdminSalaryReportMonthChangedState());
      },
    );
    on<ClearAdminSalaryVariableEvent>(
      (event, emit) {
        tempDate = null;
        isSelected = false;
        emit(ClearAdminSalaryVariableState());
      },
    );
    on<AdminSalaryReportSearchEvent>(
      (event, emit) {
        searchEmployee();
        emit(AdminSalaryReportSearchDoneState());
      },
    );
  }

  //// variables ////
  List<AdminSalaryReportModal> reportList = [];
  List<AdminSalaryReportModal> tempList = [];
  TextEditingController searchController = TextEditingController();
  TextEditingController selectedDateController = TextEditingController();
  int selectedMonthIndex = DateTime.now().month;
  int selectedYearIndex = DateTime.now().year;
  String? selectedMonth;
  bool isSelected = false;
  DateTime? tempDate;

  //// Function ////

  void searchEmployee() {
    reportList.clear();
    for (int i = 0; i < tempList.length; i++) {
      if (tempList[i]
          .employeeName
          .toLowerCase()
          .contains(searchController.text.trim().toLowerCase())) {
        reportList.add(tempList[i]);
      }
    }
  }
}

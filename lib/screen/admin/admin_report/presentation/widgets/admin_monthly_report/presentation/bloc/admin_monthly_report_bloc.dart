import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_daily_report/data/model/admin_daily_present_modal.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_daily_report/data/model/admin_daily_report_api_modal.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_report/data/repository/admin_monthly_report_api.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_report/presentation/bloc/admin_monthly_report_event.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_report/presentation/bloc/admin_monthly_report_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class AdminMonthlyReportBloc
    extends Bloc<AdminMonthlyReportEvent, AdminMonthlyReportState> {
  AdminMonthlyReportBloc() : super(AdminMonthlyReportInitialState()) {
    on<GetAdminMonthlyReportEvent>(
      (event, emit) async {
        try {
          tempList.clear();
          reportList.clear();
          searchController.clear();
          selectedDateController.clear();
          selectedMonth = DateFormat('MMMM-yyyy')
              .format(DateTime(selectedYearIndex, selectedMonthIndex))
              .toString();
          emit(LoadingAdminMonthlyReportState());
          final obj = AdminDailyReportApiModal(
              coorperateId: AppConstants.employeeLoginName!,
              userName: AppConstants.employeeCode!,
              date: "$selectedMonth-01");
          reportList = await AdminMonthlyReportApi.getMonthlyReport(obj);
          add(AdminMonthlyReportVariableClearEvent());
          tempList.addAll(reportList);
          isSelected = false;

          emit(GetAdminMonthlyReportState());
        } catch (e) {
          emit(GetAdminMonthlyReportErrorState(msg: e.toString()));
        }
      },
    );
    on<AdminMonthlyReportMonthIncrementEvent>(
      (event, emit) async {
        selectedMonthIndex++;
        selectedMonth = DateFormat('MMMM-yyyy')
            .format(DateTime(selectedYearIndex, selectedMonthIndex))
            .toString();
        emit(AdminMonthlyreportMonthChangedState());
        add(GetAdminMonthlyReportEvent());
      },
    );
    on<AdminMonthlyReportMonthDecrementEvent>(
      (event, emit) async {
        selectedMonthIndex--;
        selectedMonth = DateFormat('MMMM-yyyy')
            .format(DateTime(selectedYearIndex, selectedMonthIndex))
            .toString();
        emit(AdminMonthlyreportMonthChangedState());
        add(GetAdminMonthlyReportEvent());
      },
    );
    on<AdminMonthlyReportSearchEvent>(
      (event, emit) {
        searchEmployee();
        emit(AdminMonthlyReportSearchState());
      },
    );
    on<AdminMonthlyReportVariableClearEvent>(
      (event, emit) {
        isSelected = false;
        tempDate = null;
        searchController.clear();
        emit(AdminMonthlyreportVariableClearedState());
      },
    );
    on<AdminMonthlyReportDateSelectedEvent>(
      (event, emit) {
        isSelected = true;
        tempDate = event.selectedDate;
        selectedMonthIndex = tempDate!.month;
        selectedYearIndex = tempDate!.year;
        selectedDateController.text = tempDate.toString().substring(0, 11);
        emit(AdminMonthlyReportDateSelectedState());
      },
    );
  }

  //// variables ////
  List<AdminDailyPresentModal> reportList = [];
  List<AdminDailyPresentModal> tempList = [];
  TextEditingController searchController = TextEditingController();
  TextEditingController selectedDateController = TextEditingController();
  int selectedMonthIndex = DateTime.now().month;
  int selectedYearIndex = DateTime.now().year;
  String selectedMonth = DateFormat('MMMM-yyyy')
      .format(DateTime(DateTime.now().year, DateTime.now().month))
      .toString();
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

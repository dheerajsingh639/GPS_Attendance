import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_daily_report/data/model/admin_daily_present_modal.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_daily_report/data/model/admin_daily_report_api_modal.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_daily_report/data/repositery/admin_daily_reports_api.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_daily_report/presentation/bloc/admin_daily_reports_event.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_daily_report/presentation/bloc/admin_daily_reports_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminDailyReportsBloc
    extends Bloc<AdminDailyReportsEvent, AdminDailyReportsState> {
  AdminDailyReportsBloc() : super(AdminDailyReportInitialState()) {
    on<GetAdminDailyPresentReportEvent>(
      (event, emit) async {
        emit(LoadingAdminDailyPresentState());
        searchController.clear();
        tempList.clear();
        reportList.clear();
        tabBarIndex = 0;
        tabBarDate = DateTime.now();
        try {
          final obj = AdminDailyReportApiModal(
              coorperateId: AppConstants.employeeLoginName!,
              userName: AppConstants.employeeCode!,
              date: "${tabBarDate.year}-${tabBarDate.month}-${tabBarDate.day}");
          reportList = await AdminDailyReportsApi.getDailyPresent(obj);
          tempList.addAll(reportList);
          emit(GotAdminDailyReportsState());
        } catch (e) {
          emit(GotAdminDailyReportsErrorState(msg: e.toString()));
        }
      },
    );

    on<AdminDailyReportTabIndexChangedEvent>((event, emit) async {
      tabBarIndex = event.index;
      await _fetchDailyReports(emit, tabBarDate, tabBarIndex);
      emit(AdminDailyReportTabIndexChangedState());
    });

    on<AdminDailyReportsDateIncrementEvent>((event, emit) async {
      tabBarDate = tabBarDate.add(const Duration(days: 1));
      await _fetchDailyReports(emit, tabBarDate, tabBarIndex);
      emit(AdminDailyReportsDateChangedState());
    });

    on<AdminDailyReportsDateDecrementEvent>((event, emit) async {
      tabBarDate = tabBarDate.subtract(const Duration(days: 1));
      await _fetchDailyReports(emit, tabBarDate, tabBarIndex);
      emit(AdminDailyReportsDateChangedState());
    });


    on<AdminDailyReportSearchEvent>(
      (event, emit) {
        searchFunction();
        emit(AdminDailyReportSearchState());
      },
    );
    on<AdminDailyReportClickedEvent>(
      (event, emit) {
        // tabBarIndex = event.index;
        tabBarDate = DateTime.now();
        emit(AdminDailyReportClickedState());
        add(AdminDailyReportTabIndexChangedEvent(index: event.index));
      },
    );
  }
  ////  Variables ////
  List<AdminDailyPresentModal> reportList = [];
  List<AdminDailyPresentModal> tempList = [];
  List<String> tabBarTitle = ["Present", "Absent", "Attendance", "Late"];
  int tabBarIndex = 0;
  DateTime tabBarDate = DateTime.now();
  TextEditingController searchController = TextEditingController();

  //// Functions ////

  searchFunction() {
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

  Future<void> _fetchDailyReports(
      Emitter<AdminDailyReportsState> emit, DateTime date, int index) async {
    emit(LoadingAdminDailyPresentState());
    searchController.clear();
    tempList.clear();
    reportList.clear();

    final obj = AdminDailyReportApiModal(
      coorperateId: AppConstants.employeeLoginName!,
      userName: AppConstants.employeeCode!,
      date: "${date.year}-${date.month}-${date.day}",
    );

    try {
      dynamic result;

      switch (index) {
        case 0:
          result = await AdminDailyReportsApi.getDailyPresent(obj);
          break;
        case 1:
          result = await AdminDailyReportsApi.getDailyAbsent(obj);
          break;
        case 2:
          result = await AdminDailyReportsApi.getDailyAttendance(obj);
          break;
        default:
          result = await AdminDailyReportsApi.getDailyLate(obj);
          break;
      }

      if (result is String) {
        emit(GotAdminDailyReportsErrorState(msg: result));
      } else {
        reportList = result;
        tempList.addAll(reportList);
      }
    } catch (e) {
      emit(GotAdminDailyReportsErrorState(msg: e.toString()));
    }
  }


  Future<AdminDailyReportPdfRenderModel> getAdminDailyReportPdfRenderData(DateTime date) async {
    try {
      final obj = AdminDailyReportApiModal(
        coorperateId: AppConstants.employeeLoginName!,
        userName: AppConstants.employeeCode!,
        date: "${date.year}-${date.month}-${date.day}",
      );

      final presentList = await AdminDailyReportsApi.getDailyPresent(obj) as List<AdminDailyPresentModal>;
      final absentList = await AdminDailyReportsApi.getDailyAbsent(obj) as List<AdminDailyPresentModal>;
      final attendanceList = await AdminDailyReportsApi.getDailyAttendance(obj) as List<AdminDailyPresentModal>;
      final lateList = await AdminDailyReportsApi.getDailyLate(obj);

      return AdminDailyReportPdfRenderModel(
        reportDate: date,
        presentList: presentList,
        absentList: absentList,
        attendanceList: attendanceList,
        lateList: lateList,
      );
    } catch (e) {
      throw Exception("Failed to fetch report data for PDF: $e");
    }
  }
}

class AdminDailyReportPdfRenderModel {
  final DateTime reportDate;
  final List<AdminDailyPresentModal> presentList;
  final List<AdminDailyPresentModal> absentList;
  final List<AdminDailyPresentModal> attendanceList;
  final List<AdminDailyPresentModal> lateList;

  AdminDailyReportPdfRenderModel({
    required this.reportDate,
    required this.presentList,
    required this.absentList,
    required this.attendanceList,
    required this.lateList,
  });

  /// Helper function to check if the model is empty
  bool isEmpty() {
    return presentList.isEmpty && absentList.isEmpty && attendanceList.isEmpty && lateList.isEmpty;
  }
}
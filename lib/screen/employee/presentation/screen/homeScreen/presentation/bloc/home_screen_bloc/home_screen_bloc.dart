import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/employee_daily_report_api_modal.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/employee_daily_reports_model.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/employee_gps_report_api_model.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/employee_gps_report_model.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/employee_leave_code_api_model.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/employee_leave_history_api_model.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/employee_leave_modal.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/employee_leave_record_api_model.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/employee_leave_record_model.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/employee_monthly_report_model.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/employee_monthly_salary_report_api_model.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/employee_monthly_salary_report_model.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_event.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_state.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/repository/employee_home_screen_api.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreenBloc extends Bloc<HomeScreenEvent, HomeScreenState> {
  HomeScreenBloc() : super(HomeScreenInitialState()) {
    on<GetAllLeaveCodeEvent>(
      (event, emit) async {
        try {
          leaveTypes.clear();
          employeeReasonController.clear();
          fromDateController.clear();
          toDateController.clear();
          selectedFromLeaveDate = null;
          selectedLeaveType = null;
          selectedLeaveDurationType = null;
          selectedToLeaveDate = null;
          EmployeeLeaveCodeApiModel obj = EmployeeLeaveCodeApiModel(
              loginName: AppConstants.employeeLoginName!,
              empCode: AppConstants.employeeCode!);
          final res = await EmployeeHomeScreenApi.getLevaeCode(obj);
          if (res != null) {
            for (int i = 0; i < res.length; i++) {
              if (i == 0) {
                continue;
              }
              leaveTypes.add(res[i].entries.first.value);
            }
            // ////print(leaveTypes);

            emit(GotAllLeaveCodeState());
          } else {
            emit(GettingAllLeaveCodeErrorState(
                msg: "Something Went Wrong,Please try Again"));
          }
        } catch (e) {
          emit(GettingAllLeaveCodeErrorState(msg: e.toString()));
        }
      },
    );
    on<LeaveApplyForEmployeeEvent>(
      (event, emit) async {
        try {
          final obj = EmployeeLeaveModal(
              loginName: AppConstants.employeeLoginName!,
              username: AppConstants.employeeCode!,
              leaveCode: selectedLeaveType!,
              leaveDuration: selectedLeaveDurationType!,
              fromDate:
                  "${selectedFromLeaveDate?.year}-${selectedFromLeaveDate?.month}-${selectedFromLeaveDate?.day}",
              toDate:
                  "${selectedToLeaveDate?.year}-${selectedToLeaveDate?.month}-${selectedToLeaveDate?.day}",
              reason: employeeReasonController.text);
          final result = await EmployeeHomeScreenApi.applyLeaveEmployee(obj);
          ////print("returned after applying");
          if (result) {
            employeeReasonController.clear();
            fromDateController.clear();
            toDateController.clear();
            selectedFromLeaveDate = null;
            selectedToLeaveDate = null;
            selectedLeaveType = null;
            selectedLeaveDurationType = null;
            emit(LeaveAppliedForEmployeeState());
          } else {
            emit(LeaveAppliedForEmployeeErrorState(
                msg: "Something Went Wrong,Please try Again"));
          }
        } catch (e) {
          emit(LeaveAppliedForEmployeeErrorState(msg: e.toString()));
        }
      },
    );
    on<GetEmployeeDailyReportEvent>(
      (event, emit) async {
        try {
          final obj = EmployeeDailyReportApiModal(
              loginName: AppConstants.employeeLoginName!,
              empCode: AppConstants.employeeCode!,
              date:
                  "${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}");
          employeeDailyReportsModel =
              await EmployeeHomeScreenApi.getDailyReportPresent(obj);
          emit(GotEmployeeDailyReportState());
        } catch (e) {
          emit(GotEmployeeDailyReportErrorState(msg: e.toString()));
        }
      },
    );
    on<GetEmployeeDailyPresentReportWithDateEvent>(
      (event, emit) async {
        final obj = EmployeeDailyReportApiModal(
            loginName: AppConstants.employeeLoginName!,
            empCode: AppConstants.employeeCode!,
            date: "${event.date.year}-${event.date.month}-${event.date.day}");
        final result = await EmployeeHomeScreenApi.getDailyReportPresent(obj);
        employeeDailyReportsModel = result;
        emit(GotEmployeeDailyPresentReportWithDateState());
      },
    );
    on<GetEmployeeDailyAbsentReportWithDateEvent>(
      (event, emit) async {
        final obj = EmployeeDailyReportApiModal(
            loginName: AppConstants.employeeLoginName!,
            empCode: AppConstants.employeeCode!,
            date: "${event.date.year}-${event.date.month}-${event.date.day}");
        final result = await EmployeeHomeScreenApi.getDailyReportAbsent(obj);
        employeeDailyReportsModel = result;
        emit(GotEmployeeDailyAbsentReportWithDateState());
      },
    );
    on<GetEmployeeDailyAttendanceReportWithDateEvent>(
      (event, emit) async {
        final obj = EmployeeDailyReportApiModal(
            loginName: AppConstants.employeeLoginName!,
            empCode: AppConstants.employeeCode!,
            date: "${event.date.year}-${event.date.month}-${event.date.day}");
        final result =
            await EmployeeHomeScreenApi.getDailyReportAttendance(obj);
        employeeDailyReportsModel = result;
        emit(GotEmployeeDailyAttendanceReportWithDateState());
      },
    );
    on<EmployeeGpsReportDateSelectedEvent>(
      (event, emit) async {
        employeeSelectedGpsDate = event.selectedDate;
        employeeGpsController.text =
            DateFormat("d-MMMM-y").format(event.selectedDate);
        emit(EmployeeGpsReportDateSelectedState());
      },
    );

    on<GetEmployeeGpsReportEvent>(
      (event, emit) async {
        emit(GettingEmployeeGpsReportState());
        final date = employeeSelectedGpsDate;
        final obj = EmployeeGpsReportApiModel(
            loginName: AppConstants.employeeLoginName!,
            empCode: AppConstants.employeeCode!,
            date: "${date!.year}-${date.month}-${date.day}");
        try {
          final result = await EmployeeHomeScreenApi.getEmployeeGpsReport(obj);
          if (result.runtimeType == String) {
            emit(GotEmployeeGpsReportErrorState(msg: result.toString()));
          } else {
            employeeGpsReport = result;
            employeeGpsController.clear();
            tempEmployeeSelectedGpsDate = employeeSelectedGpsDate;
            employeeSelectedGpsDate = null;
            emit(GotEmployeeGpsReportState());
            emit(EmployeeGpsReportDateSelectedState());
          }
        } catch (e) {
          emit(GotEmployeeGpsReportErrorState(msg: e.toString()));
        }
      },
    );

    on<GetEmployeeLeaveRecordEvent>(
      (event, emit) async {
        try {
          emit(GettingEmployeeLeaveRecordState());
          final obj = EmployeeLeaveRecordApiModel(
              coorperateId: AppConstants.employeeLoginName!,
              employeeCode: AppConstants.employeeCode!,
              year: DateTime.now().year.toString());
          employeeLeaveRecord =
              await EmployeeHomeScreenApi.getEmployeeLeaveRecord(obj);

          calculateOfLeave(employeeLeaveRecord);
          emit(GotEmployeeLeaveRecordState());
        } catch (e) {
          emit(GotEmployeeLeaveRecordErrorState(msg: e.toString()));
        }
        try {
          final date = DateTime.now().subtract(const Duration(days: 90));
          final obj2 = EmployeeLeaveHistoryApiModel(
              coorperateId: AppConstants.employeeLoginName!,
              userName: AppConstants.employeeCode!,
              fromDate: "${date.year}-${date.month}-${date.day}",
              toDate:
                  "${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}");
          leaveHistory = await EmployeeHomeScreenApi.leaveHistory(obj2);
          emit(GotEmployeeLeaveRecordState());
        } catch (e) {
          emit(GotEmployeeLeaveRecordErrorState(msg: e.toString()));
        }
      },
    );
    on<EmployeeMonthlySalaryReportMonthSetEvent>(
      (event, emit) {
        employeeSalarySelectedMonthIndex = event.selectedDate.month;
        employeeSalarySelectedYearIndex = event.selectedDate.year;
        employeeSalarySelectedMonth = DateFormat('MMMM-yyyy')
            .format(DateTime(employeeSalarySelectedYearIndex,
                employeeSalarySelectedMonthIndex))
            .toString();
        emit(EmployeeMonthlySalaryMonthSetState());
      },
    );

    on<GetEmployeeMonthlySalaryReportEvent>(
      (event, emit) async {
        try {
          emit(LoadingEmployeeMonthlySalaryState());
          final obj = EmployeeMonthlySalaryReportApiModel(
              coorperateId: AppConstants.employeeLoginName!,
              empCode: AppConstants.employeeCode!,
              date:
                  "${DateFormat('yyyy-MM').format(DateTime(employeeSalarySelectedYearIndex, employeeSalarySelectedMonthIndex)).toString()}-01");
          employeeMonthlySalaryReportModel =
              await EmployeeHomeScreenApi.getSalaryReport(obj);

          emit(GotEmployeeMonthlySalaryState());
        } catch (e) {
          emit(GotEmployeeMonthlySalaryErrorState(msg: e.toString()));
        }
      },
    );
    on<EmployeeMonthlySalaryMonthIncrementEvent>(
      (event, emit) async {
        employeeSalarySelectedMonthIndex++;
        emit(LoadingEmployeeMonthlySalaryState());

        employeeSalarySelectedMonth = DateFormat('MMMM-yyyy')
            .format(DateTime(employeeSalarySelectedYearIndex,
                employeeSalarySelectedMonthIndex))
            .toString();
        final obj = EmployeeMonthlySalaryReportApiModel(
            coorperateId: AppConstants.employeeLoginName!,
            empCode: AppConstants.employeeCode!,
            date:
                "${DateFormat('yyyy-M').format(DateTime(employeeSalarySelectedYearIndex, employeeSalarySelectedMonthIndex)).toString()}-01");
        employeeMonthlySalaryReportModel =
            await EmployeeHomeScreenApi.getSalaryReport(obj);
        emit(EmployeeMonthlySalaryMonthChangedState());
        // add(GetEmployeeMonthlySalaryReportEvent());
      },
    );
    on<EmployeeMonthlySalaryMonthDecrementEvent>(
      (event, emit) async {
        employeeSalarySelectedMonthIndex--;
        emit(LoadingEmployeeMonthlySalaryState());

        employeeSalarySelectedMonth = DateFormat('MMMM-yyyy')
            .format(DateTime(employeeSalarySelectedYearIndex,
                employeeSalarySelectedMonthIndex))
            .toString();
        final obj = EmployeeMonthlySalaryReportApiModel(
            coorperateId: AppConstants.employeeLoginName!,
            empCode: AppConstants.employeeCode!,
            date:
                "${DateFormat('yyyy-M').format(DateTime(employeeSalarySelectedYearIndex, employeeSalarySelectedMonthIndex)).toString()}-01");
        employeeMonthlySalaryReportModel =
            await EmployeeHomeScreenApi.getSalaryReport(obj);
        emit(EmployeeMonthlySalaryMonthChangedState());
      },
    );

    on<EmployeeMonthlyReportMonthSetEvent>(
      (event, emit) {
        employeeMonthlyDateController.text =
            DateFormat("d-MMMM-y").format(event.selectedDate);
        employeeMonthlyReportSelectedMonthIndex = event.selectedDate.month;
        employeeMonthlyReportSelectedYearIndex = event.selectedDate.year;
        employeeMonthlyReportSelectedMonth = DateFormat('MMMM-yyyy')
            .format(DateTime(employeeMonthlyReportSelectedYearIndex,
                employeeMonthlyReportSelectedMonthIndex))
            .toString();
        emit(EmployeeMonthlyReportMonthSetState());
      },
    );
    on<GetEmployeeMonthlyReportEvent>(
      (event, emit) async {
        try {
          emit(LoadingEmployeeMonthlyReportState());
          final obj = EmployeeDailyReportApiModal(
              loginName: AppConstants.employeeLoginName!,
              empCode: AppConstants.employeeCode!,
              date: "$employeeMonthlyReportSelectedMonth-01");
          employeeMonthlyReportModel =
              await EmployeeHomeScreenApi.getMonthlyReport(obj);
          employeeMonthlyDateController.clear();
          emit(GotEmployeeMonthlyReportState());
        } catch (e) {
          emit(GotEmployeeMonthlyReportErrorState(msg: e.toString()));
        }
      },
    );
    on<EmployeeMonthlyReportMonthIncrementEvent>(
      (event, emit) async {
        employeeMonthlyReportSelectedMonthIndex++;
        emit(LoadingEmployeeMonthlyReportState());
        employeeMonthlyReportSelectedMonth = DateFormat('MMMM-yyyy')
            .format(DateTime(employeeMonthlyReportSelectedYearIndex,
                employeeMonthlyReportSelectedMonthIndex))
            .toString();
        final obj = EmployeeDailyReportApiModal(
            loginName: AppConstants.employeeLoginName!,
            empCode: AppConstants.employeeCode!,
            date: "$employeeMonthlyReportSelectedMonth-01");
        employeeMonthlyReportModel =
            await EmployeeHomeScreenApi.getMonthlyReport(obj);
        emit(EmployeeMonthlyReportMonthChangedState());
      },
    );
    on<EmployeeMonthlyReportMonthDecrementEvent>(
      (event, emit) async {
        employeeMonthlyReportSelectedMonthIndex--;
        emit(LoadingEmployeeMonthlyReportState());
        employeeMonthlyReportSelectedMonth = DateFormat('MMMM-yyyy')
            .format(DateTime(employeeMonthlyReportSelectedYearIndex,
                employeeMonthlyReportSelectedMonthIndex))
            .toString();
        final obj = EmployeeDailyReportApiModal(
            loginName: AppConstants.employeeLoginName!,
            empCode: AppConstants.employeeCode!,
            date: "$employeeMonthlyReportSelectedMonth-01");
        employeeMonthlyReportModel =
            await EmployeeHomeScreenApi.getMonthlyReport(obj);
        emit(EmployeeMonthlyReportMonthChangedState());
      },
    );
  }

  //variables related to daily report //

  EmployeeDailyReportsModel? employeeDailyReportsModel;

  // variables related to apply leave//

  List<String> leaveTypes = [];
  DateTime? selectedFromLeaveDate;
  DateTime? selectedToLeaveDate;
  String? selectedLeaveType;
  String? selectedLeaveDurationType;
  final TextEditingController employeeReasonController =
      TextEditingController();
  final TextEditingController fromDateController = TextEditingController();
  final TextEditingController toDateController = TextEditingController();
  final TextEditingController leaveDurationController = TextEditingController();
  List<dynamic> leaveDurationTypeList = ["Full Day", "Half Day", "Quarter", "Three Fourth"];

  //Variables related to gps report//

  final TextEditingController employeeGpsController = TextEditingController();
  DateTime? employeeSelectedGpsDate;
  DateTime? tempEmployeeSelectedGpsDate;
  List<EmployeeGpsReportModel> employeeGpsReport = [];

  // variables and functions related to leave record//

  double employeeTotalLeave = 0;
  double employeeUsedLeave = 0;
  double employeeBalanceLeave = 0;
  List<EmployeeLeaveRecordModel> employeeLeaveRecord = [];
  List<dynamic> leaveHistory = [];

  calculateOfLeave(List<EmployeeLeaveRecordModel> arr) {
    double sum = 0, balance = 0, used = 0;
    for (int i = 0; i < arr.length; i++) {
      sum += arr[i].total;
      used += arr[i].used;
      balance += arr[i].balance;
    }
    employeeTotalLeave = sum;
    employeeUsedLeave = used;
    employeeBalanceLeave = balance;
  }

  // variables and functions related to salary report//

  int employeeSalarySelectedMonthIndex = DateTime.now().month;
  int employeeSalarySelectedYearIndex = DateTime.now().year;
  String? employeeSalarySelectedMonth;
  EmployeeMonthlySalaryReportModel? employeeMonthlySalaryReportModel;

  // variable related to monthly report //
  TextEditingController employeeMonthlyDateController = TextEditingController();
  int employeeMonthlyReportSelectedMonthIndex = DateTime.now().month;
  int employeeMonthlyReportSelectedYearIndex = DateTime.now().year;
  String? employeeMonthlyReportSelectedMonth;
  EmployeeMonthlyReportModel? employeeMonthlyReportModel;
}

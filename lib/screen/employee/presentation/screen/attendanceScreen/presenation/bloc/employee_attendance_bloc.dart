import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/employee/presentation/screen/attendanceScreen/data/model/employee_attendance_api_modal.dart';
import 'package:biometrics/screen/employee/presentation/screen/attendanceScreen/data/model/employee_attendance_model.dart';
import 'package:biometrics/screen/employee/presentation/screen/attendanceScreen/data/repository/employee_attendance_api.dart';
import 'package:biometrics/screen/employee/presentation/screen/attendanceScreen/presenation/bloc/employee_attendance_state.dart';
import 'package:biometrics/screen/employee/presentation/screen/attendanceScreen/presenation/bloc/employee_attendance_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class EmployeeAttendanceBloc
    extends Bloc<EmployeeAttendanceEvent, EmployeeAttendanceState> {
  EmployeeAttendanceBloc() : super(EmployeeAttendaceInitialState()) {
    on<EmployeeAttendanceGetEvent>((event, emit) async {
      attendanceList.clear();
      monthIndex = DateTime.now().month;
      emit(EmployeeAttendanceGettingstate());
      month = DateFormat('MMMM-yyyy')
          .format(DateTime(DateTime.now().year, monthIndex))
          .toString();

      final obj = EmployeeAttendanceApiModal(
          loginName: AppConstants.employeeLoginName.toString(),
          employeeId: AppConstants.employeeCode.toString(),
          date: "$month-${DateTime.now().day}");
      final result =
          await EmployeeAttendanceApi.getEmployeeMonthlyAttendance(obj);
      if (result.runtimeType == String) {
        emit(EmployeeAttendanceGotErrorstate(msg: result));
      } else {
        attendanceList = result;
        attendanceList.sort((a, b) => a.date.compareTo(b.date));
        emit(EmployeeAttendanceGotstate());
      }
    });
    on<EmployeeAttendanceMonthIncrementEvent>(
      (event, emit) async {
        monthIndex++;

        if (monthIndex == DateTime.now().month) {
          add(EmployeeAttendanceGetEvent());
        } else if (monthIndex > DateTime.now().month) {
          monthIndex--;
          add(EmployeeAttendanceGetEvent());
        } else {
          emit(EmployeeAttendanceGettingstate());
          attendanceList.clear();

          month = DateFormat('MMMM-yyyy')
              .format(DateTime(DateTime.now().year, monthIndex))
              .toString();
          final date = DateTime(DateTime.now().year, monthIndex + 1, 0);
          print("date in new method=${date.day} $monthIndex");
          final obj = EmployeeAttendanceApiModal(
              loginName: AppConstants.employeeLoginName.toString(),
              employeeId: AppConstants.employeeCode.toString(),
              date: "$month-${date.day}");
          final result =
              await EmployeeAttendanceApi.getEmployeeMonthlyAttendance(obj);
          if (result.runtimeType == String) {
            emit(EmployeeAttendanceGotErrorstate(msg: result));
          } else {
            attendanceList = result;
            attendanceList.sort((a, b) => a.date.compareTo(b.date));
            emit(EmployeeAttendanceMonthIndexChangedEvent());
          }
        }
      },
    );

    on<EmployeeAttendanceMonthDecrementEvent>(
      (event, emit) async {
        monthIndex--;

        if (monthIndex == DateTime.now().month) {
          add(EmployeeAttendanceGetEvent());
        } else {
          attendanceList.clear();
          emit(EmployeeAttendanceGettingstate());
          month = DateFormat('MMMM-yyyy')
              .format(DateTime(DateTime.now().year, monthIndex))
              .toString();
          final date = DateTime(DateTime.now().year, monthIndex + 1, 0);
          print("date in new method=${date.day} $monthIndex");

          final obj = EmployeeAttendanceApiModal(
              loginName: AppConstants.employeeLoginName.toString(),
              employeeId: AppConstants.employeeCode.toString(),
              date: "$month-${date.day}");
          final result =
              await EmployeeAttendanceApi.getEmployeeMonthlyAttendance(obj);
          if (result.runtimeType == String) {
            emit(EmployeeAttendanceGotErrorstate(msg: result));
          } else {
            attendanceList = result;
            attendanceList.sort((a, b) => a.date.compareTo(b.date));
            emit(EmployeeAttendanceMonthIndexChangedEvent());
          }
        }
      },
    );
  }

  int monthIndex = DateTime.now().month;
  int year = DateTime.now().year;

  String month = DateFormat('MMMM-yyyy')
      .format(DateTime(DateTime.now().year, DateTime.now().month))
      .toString();
  List<EmployeeAttendanceModel> attendanceList = [];
  bool isWeeklyOff = false;

  // timeCalculator(EmployeeAttendanceModel val) {
  //   if (val.outTime == "00:00" || val.inTime == "00:00") {
  //     return "00:00";
  //   }
  //   final split = val.date.split("/");

  //   isWeeklyOff =
  //       DateTime.parse("${split[2]}-${split[1]}-${split[0]}").weekday ==
  //           DateTime.sunday;
  //   if (val.outTime == "00:00" && val.inTime != "00:00") {
  //     return "Out Time is Not Marked";
  //   } else if (val.inTime == "00:00" && val.outTime != "00:00") {
  //     return "In Time is Not Marked";
  //   }
  //   DateFormat format = DateFormat("HH:mm"); // 24-hour format
  //   try {
  //     DateTime start = format.parse(val.inTime);
  //     DateTime end = format.parse(val.outTime);

  //     // Handle cases where the end time is on the next day
  //     // if (end.isBefore(start)) {
  //     //   //print("keriyo");
  //     //   end = end.add(const Duration(days: 1));
  //     // }

  //     // Calculate the difference using Duration
  //     Duration difference = end.difference(start);

  //     // Format the difference into HH:mm
  //     String formattedDifference =
  //         '${difference.inHours.toString().padLeft(2, '0')}:${(difference.inMinutes % 60).toString().padLeft(2, '0')} ';
  //     return formattedDifference;
  //   } catch (e) {
  //     return "00:00 ";
  //   }
  // }
}

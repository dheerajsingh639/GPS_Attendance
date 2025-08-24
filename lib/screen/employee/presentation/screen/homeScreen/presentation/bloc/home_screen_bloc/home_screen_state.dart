abstract class HomeScreenState {}

class HomeScreenInitialState extends HomeScreenState {}

class GotAllLeaveCodeState extends HomeScreenState {}

class GettingAllLeaveCodeErrorState extends HomeScreenState {
  final String msg;

  GettingAllLeaveCodeErrorState({required this.msg});
}

class LeaveAppliedForEmployeeState extends HomeScreenState {}

class LeaveAppliedForEmployeeErrorState extends HomeScreenState {
  final String msg;

  LeaveAppliedForEmployeeErrorState({required this.msg});
}

class GotEmployeeDailyReportState extends HomeScreenState {}

class GotEmployeeDailyReportErrorState extends HomeScreenState {
  final String msg;

  GotEmployeeDailyReportErrorState({required this.msg});
}

class GotEmployeeDailyPresentReportWithDateState extends HomeScreenState {}

class GotEmployeeDailyAbsentReportWithDateState extends HomeScreenState {}

class GotEmployeeDailyAttendanceReportWithDateState extends HomeScreenState {}

class EmployeeGpsReportDateSelectedState extends HomeScreenState {}

class GotEmployeeGpsReportState extends HomeScreenState {}

class GettingEmployeeGpsReportState extends HomeScreenState {}

class GotEmployeeGpsReportErrorState extends HomeScreenState {
  final String msg;

  GotEmployeeGpsReportErrorState({required this.msg});
}

class GettingEmployeeLeaveRecordState extends HomeScreenState {}

class GotEmployeeLeaveRecordState extends HomeScreenState {}

class GotEmployeeLeaveRecordErrorState extends HomeScreenState {
  final String msg;

  GotEmployeeLeaveRecordErrorState({required this.msg});
}

class EmployeeMonthlySalaryMonthSetState extends HomeScreenState {}

class LoadingEmployeeMonthlySalaryState extends HomeScreenState {}

class GotEmployeeMonthlySalaryState extends HomeScreenState {}

class GotEmployeeMonthlySalaryErrorState extends HomeScreenState {
  final String msg;

  GotEmployeeMonthlySalaryErrorState({required this.msg});
}

class EmployeeMonthlySalaryMonthChangedState extends HomeScreenState {}

class EmployeeMonthlyReportMonthSetState extends HomeScreenState {}

class LoadingEmployeeMonthlyReportState extends HomeScreenState {}

class GotEmployeeMonthlyReportState extends HomeScreenState {}

class GotEmployeeMonthlyReportErrorState extends HomeScreenState {
  final String msg;

  GotEmployeeMonthlyReportErrorState({required this.msg});
}

class EmployeeMonthlyReportMonthChangedState extends HomeScreenState {}

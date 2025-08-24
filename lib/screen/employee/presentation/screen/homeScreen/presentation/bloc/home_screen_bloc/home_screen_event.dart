abstract class HomeScreenEvent {}

class GetAllLeaveCodeEvent extends HomeScreenEvent {}

class LeaveApplyForEmployeeEvent extends HomeScreenEvent {}

class GetEmployeeDailyReportEvent extends HomeScreenEvent {}

class GetEmployeeDailyPresentReportWithDateEvent extends HomeScreenEvent {
  final DateTime date;
  GetEmployeeDailyPresentReportWithDateEvent({required this.date});
}

class GetEmployeeDailyAbsentReportWithDateEvent extends HomeScreenEvent {
  final DateTime date;
  GetEmployeeDailyAbsentReportWithDateEvent({required this.date});
}

class GetEmployeeDailyAttendanceReportWithDateEvent extends HomeScreenEvent {
  final DateTime date;
  GetEmployeeDailyAttendanceReportWithDateEvent({required this.date});
}

class GetEmployeeGpsReportEvent extends HomeScreenEvent {}

class EmployeeGpsReportDateSelectedEvent extends HomeScreenEvent {
  final DateTime selectedDate;

  EmployeeGpsReportDateSelectedEvent({required this.selectedDate});
}

class GetEmployeeLeaveRecordEvent extends HomeScreenEvent {}

class EmployeeMonthlySalaryReportMonthSetEvent extends HomeScreenEvent {
  final DateTime selectedDate;

  EmployeeMonthlySalaryReportMonthSetEvent({required this.selectedDate});
}

class GetEmployeeMonthlySalaryReportEvent extends HomeScreenEvent {}

class EmployeeMonthlySalaryMonthIncrementEvent extends HomeScreenEvent {}

class EmployeeMonthlySalaryMonthDecrementEvent extends HomeScreenEvent {}

class EmployeeMonthlyReportMonthSetEvent extends HomeScreenEvent {
  final DateTime selectedDate;

  EmployeeMonthlyReportMonthSetEvent({required this.selectedDate});
}

class GetEmployeeMonthlyReportEvent extends HomeScreenEvent {}

class EmployeeMonthlyReportMonthIncrementEvent extends HomeScreenEvent {}

class EmployeeMonthlyReportMonthDecrementEvent extends HomeScreenEvent {}

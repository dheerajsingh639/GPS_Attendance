abstract class AdminSalaryReportEvent {}

class AdminSalaryReportDatePickedEvent extends AdminSalaryReportEvent {
  final DateTime pickedDate;

  AdminSalaryReportDatePickedEvent({required this.pickedDate});
}

class GetAdminSalaryReportEvent extends AdminSalaryReportEvent {}

class AdminSalaryReportMonthIncrementEvent extends AdminSalaryReportEvent {}

class AdminSalaryReportMonthDecrementEvent extends AdminSalaryReportEvent {}

class AdminSalaryReportSearchEvent extends AdminSalaryReportEvent {}

class ClearAdminSalaryVariableEvent extends AdminSalaryReportEvent {}

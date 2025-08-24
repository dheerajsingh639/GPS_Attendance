abstract class AdminSalaryReportState {}

class AdminSalaryReportInitialState extends AdminSalaryReportState {}

class AdminSalaryReportDatePickedState extends AdminSalaryReportState {}

class LoadingAdminSalaryReportState extends AdminSalaryReportState {}

class GotAdminSalaryReportState extends AdminSalaryReportState {}

class GotAdminSalaryReportErrorState extends AdminSalaryReportState {
  final String msg;

  GotAdminSalaryReportErrorState({required this.msg});
}

class AdminSalaryReportMonthChangedState extends AdminSalaryReportState {}

class AdminSalaryReportSearchDoneState extends AdminSalaryReportState {}

class ClearAdminSalaryVariableState extends AdminSalaryReportState {}

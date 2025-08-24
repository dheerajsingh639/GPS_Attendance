abstract class AdminMonthlyReportEvent {}

class GetAdminMonthlyReportEvent extends AdminMonthlyReportEvent {}

class AdminMonthlyReportSearchEvent extends AdminMonthlyReportEvent {}

class AdminMonthlyReportMonthIncrementEvent extends AdminMonthlyReportEvent {}

class AdminMonthlyReportMonthDecrementEvent extends AdminMonthlyReportEvent {}

class AdminMonthlyReportVariableClearEvent extends AdminMonthlyReportEvent {}

class AdminMonthlyReportDateSelectedEvent extends AdminMonthlyReportEvent {
  final DateTime selectedDate;

  AdminMonthlyReportDateSelectedEvent({required this.selectedDate});
}

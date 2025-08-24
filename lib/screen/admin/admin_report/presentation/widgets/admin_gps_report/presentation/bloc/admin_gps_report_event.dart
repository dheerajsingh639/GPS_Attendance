abstract class AdminGpsReportEvent {}

class GetAdminGpsReportAllEmployeesEvent extends AdminGpsReportEvent {}

class AdminGpsReportDateSelectedEvent extends AdminGpsReportEvent {
  final DateTime date;

  AdminGpsReportDateSelectedEvent({required this.date});
}

class GetAdminGpsReportEvent extends AdminGpsReportEvent {}

class AdminGpsReportSearchEvent extends AdminGpsReportEvent {}

class AdminGpsReportDayIncrementEvent extends AdminGpsReportEvent {}

class AdminGpsReportCreateMapEvent extends AdminGpsReportEvent {
  final String empCode;
  final String image;
  final String? date;

  AdminGpsReportCreateMapEvent(
      {required this.empCode, required this.image, this.date});
}

class AdminGpsReportDayDecrementEvent extends AdminGpsReportEvent {}

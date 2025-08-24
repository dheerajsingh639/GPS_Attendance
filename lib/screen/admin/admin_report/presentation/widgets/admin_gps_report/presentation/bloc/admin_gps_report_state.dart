abstract class AdminGpsReportState {}

class AdminGpsReportInitialState extends AdminGpsReportState {}

class LoadingAdminGpsReportAllEmployeesState extends AdminGpsReportState {}

class GotAdminGpsReportAllEmployeesState extends AdminGpsReportState {}

class GotAdminGpsReportAllEmployeesErrorState extends AdminGpsReportState {
  final String msg;

  GotAdminGpsReportAllEmployeesErrorState({required this.msg});
}

class AdminGpsReportDateSelectedState extends AdminGpsReportState {}

class LoadingAdminGpsReportState extends AdminGpsReportState {}

class GotAdminGpsReportState extends AdminGpsReportState {}

class GotAdminGpsReportErrorState extends AdminGpsReportState {
  final String msg;

  GotAdminGpsReportErrorState({required this.msg});
}

class AdminGpsReportSearchState extends AdminGpsReportState {}

class AdminGpsReportDayChangedState extends AdminGpsReportState {}

class AdminGpsReportCreateMapState extends AdminGpsReportState {}

class AdminGpsReportGetRouteErrorState extends AdminGpsReportState {
  final String msg;

  AdminGpsReportGetRouteErrorState({required this.msg});
}

class AdminGpsReportPolyLineAddedState extends AdminGpsReportState {}

class AdminGpsReportPolyLineErrorState extends AdminGpsReportState {
  final String msg;

  AdminGpsReportPolyLineErrorState({required this.msg});
}

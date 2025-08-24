abstract class AdminMonthlyReportState {}

class AdminMonthlyReportInitialState extends AdminMonthlyReportState {}

class LoadingAdminMonthlyReportState extends AdminMonthlyReportState {}

class GetAdminMonthlyReportState extends AdminMonthlyReportState {}

class GetAdminMonthlyReportErrorState extends AdminMonthlyReportState {
  final String msg;

  GetAdminMonthlyReportErrorState({required this.msg});
}

class AdminMonthlyReportSearchState extends AdminMonthlyReportState {}

class AdminMonthlyreportMonthChangedState extends AdminMonthlyReportState {}

class AdminMonthlyreportVariableClearedState extends AdminMonthlyReportState {}

class AdminMonthlyReportDateSelectedState extends AdminMonthlyReportState {}

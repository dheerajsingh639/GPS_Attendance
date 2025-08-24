part of 'admin_monthly_gps_report_bloc.dart';

@immutable
sealed class AdminMonthlyGpsReportState {}

final class AdminMonthlyGpsReportInitialState
    extends AdminMonthlyGpsReportState {}

final class AdminMonthlyGpsReportLoadingReportState
    extends AdminMonthlyGpsReportState {}

final class AdminMonthlyGpsReportFieldErrorState
    extends AdminMonthlyGpsReportState {
  final String msg;

  AdminMonthlyGpsReportFieldErrorState({required this.msg});
}

final class AdminMonthlyGpsReportGotSuccessState
    extends AdminMonthlyGpsReportState {
  final String msg = "";

  AdminMonthlyGpsReportGotSuccessState();
}

final class AdminMonthlyGpsReportSearchState
    extends AdminMonthlyGpsReportState {}

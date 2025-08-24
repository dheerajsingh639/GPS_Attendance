part of 'admin_monthly_gps_report_bloc.dart';

@immutable
sealed class AdminMonthlyGpsReportEvent {}

final class AdminGetMonthlyGpsReportClickedEvent
    extends AdminMonthlyGpsReportEvent {}

final class AdminGetMonthlyGpsReportViewDetailsClickedEvent
    extends AdminMonthlyGpsReportEvent {
  final String empCode;
  AdminGetMonthlyGpsReportViewDetailsClickedEvent({required this.empCode});
}

final class AdminGetMonthlyGpsReportvariableClearEvent
    extends AdminMonthlyGpsReportEvent {}

final class AdminGetMonthlyGpsReportSearchEvent
    extends AdminMonthlyGpsReportEvent {}

final class AdminGetMonthlyGpsDateSelectClickedEvent
    extends AdminMonthlyGpsReportEvent {
  final int index;
  final BuildContext ctx;

  AdminGetMonthlyGpsDateSelectClickedEvent(
      {required this.index, required this.ctx});
}

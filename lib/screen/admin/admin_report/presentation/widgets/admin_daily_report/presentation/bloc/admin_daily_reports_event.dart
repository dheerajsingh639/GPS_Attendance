abstract class AdminDailyReportsEvent {}

class GetAdminDailyPresentReportEvent extends AdminDailyReportsEvent {}

class AdminDailyReportTabIndexChangedEvent extends AdminDailyReportsEvent {
  final int index;

  AdminDailyReportTabIndexChangedEvent({required this.index});
}

class AdminDailyReportsDateIncrementEvent extends AdminDailyReportsEvent {}

class AdminDailyReportsDateDecrementEvent extends AdminDailyReportsEvent {}

class AdminDailyReportSearchEvent extends AdminDailyReportsEvent {}

class AdminDailyReportClickedEvent extends AdminDailyReportsEvent {
  final int index;

  AdminDailyReportClickedEvent({required this.index});
}

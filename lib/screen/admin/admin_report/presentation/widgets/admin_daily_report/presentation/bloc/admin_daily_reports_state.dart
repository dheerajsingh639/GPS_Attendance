abstract class AdminDailyReportsState {}

class AdminDailyReportInitialState extends AdminDailyReportsState {}

class LoadingAdminDailyPresentState extends AdminDailyReportsState {}

class AdminDailyReportTabIndexChangedState extends AdminDailyReportsState {}

class AdminDailyReportsDateChangedState extends AdminDailyReportsState {}

class GotAdminDailyReportsState extends AdminDailyReportsState {}

class GotAdminDailyReportsErrorState extends AdminDailyReportsState {
  final String msg;

  GotAdminDailyReportsErrorState({required this.msg});
}

class AdminDailyReportSearchState extends AdminDailyReportsState {}

class AdminDailyReportClickedState extends AdminDailyReportsState {}

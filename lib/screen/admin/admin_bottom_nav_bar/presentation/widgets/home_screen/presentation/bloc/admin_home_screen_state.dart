part of 'admin_home_screen_bloc.dart';

sealed class AdminHomeScreenState {
  final List<String> attendanceDetails;
  final bool isLoading;

  const AdminHomeScreenState({
    this.attendanceDetails = const [],
    this.isLoading = false,
  });
}

final class AdminHomeScreenInitialState extends AdminHomeScreenState {
  const AdminHomeScreenInitialState() : super();
}

final class AdminHomeScreenGettingEmployeesCountState
    extends AdminHomeScreenState {
  const AdminHomeScreenGettingEmployeesCountState()
      : super(isLoading: true);
}

final class AdminHomeScreenGotEmployeesCountErrorState
    extends AdminHomeScreenState {
  final String msg;

  const AdminHomeScreenGotEmployeesCountErrorState({
    required this.msg,
  }) : super();
}

final class AdminHomeScreenGotEmployeesCountState
    extends AdminHomeScreenState {
  const AdminHomeScreenGotEmployeesCountState({
    required List<String> attendanceDetails,
  }) : super(attendanceDetails: attendanceDetails);
}

final class AdminHomeScreenShowLicenseWarningState
    extends AdminHomeScreenState {
  final String msg;

  const AdminHomeScreenShowLicenseWarningState({required this.msg});
}

final class AdminHomeScreenShowLicenseRenewErrorState
    extends AdminHomeScreenState {
  final String msg;

  const AdminHomeScreenShowLicenseRenewErrorState({required this.msg});
}

final class AdminHomeScreenUpdatePopupState extends AdminHomeScreenState {
  final String msg = "please update your information";
  const AdminHomeScreenUpdatePopupState();
}

final class AdminHomeScreenLogoutState extends AdminHomeScreenState {
  final String msg = "Another User Logged in using this Credentials";
  const AdminHomeScreenLogoutState();
}

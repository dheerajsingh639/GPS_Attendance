part of 'admin_team_attendance_bloc.dart';

sealed class AdminTeamAttendanceState {}

final class AdminTeamAttendanceInitialState extends AdminTeamAttendanceState {}

final class AdminTeamAttendanceGettingAllEmployeeState
    extends AdminTeamAttendanceState {}

final class AdminTeamAttendanceGotAllEmployeeSuccessState
    extends AdminTeamAttendanceState {}

final class AdminTeamAttendanceGotAllEmployeeErrorState
    extends AdminTeamAttendanceState {
  final String msg;

  AdminTeamAttendanceGotAllEmployeeErrorState({required this.msg});
}

final class AdminTeamAttendanceSearchState extends AdminTeamAttendanceState {}

final class AdminTeamAttendanceAttendanceMarkedState
    extends AdminTeamAttendanceState {
  final String msg;

  AdminTeamAttendanceAttendanceMarkedState({required this.msg});
}

final class AdminTeamAttendanceGettingLocationState
    extends AdminTeamAttendanceState {}

final class AdminTeamAttendanceGotLocationState
    extends AdminTeamAttendanceState {}

final class AdminTeamAttendanceRemarkClickedErrorState
    extends AdminTeamAttendanceState {
  final String msg;

  AdminTeamAttendanceRemarkClickedErrorState({required this.msg});
}

part of 'admin_team_attendance_bloc.dart';

sealed class AdminTeamAttendanceEvent {}

final class AdminTeamAttendanceGetAllEmployeeEvent
    extends AdminTeamAttendanceEvent {
  final BuildContext ctx;

  AdminTeamAttendanceGetAllEmployeeEvent({required this.ctx});
}

final class AdminTeamAttendanceSearchEvent extends AdminTeamAttendanceEvent {}

final class AdminTeamAttendanceRemarkClickedEvent
    extends AdminTeamAttendanceEvent {
  final String empCode;
  final BuildContext ctx;

  AdminTeamAttendanceRemarkClickedEvent(
      {required this.empCode, required this.ctx});
}

final class AdminTeamAttendanceRemarkClickedDemoEvent
    extends AdminTeamAttendanceEvent {}

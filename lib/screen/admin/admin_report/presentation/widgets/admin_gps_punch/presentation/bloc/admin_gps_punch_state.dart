part of 'admin_gps_punch_bloc.dart';

sealed class AdminGpsPunchState {}

final class AdminGpsPunchInitialState extends AdminGpsPunchState {}

final class AdminGpsPunchDateSelectedState extends AdminGpsPunchState {}

final class AdminGpsPunchGetClickedState extends AdminGpsPunchState {}

final class AdminGpsPunchGetClickedFieldErrorState extends AdminGpsPunchState {
  final String msg = "Please Select a Date";
}

final class AdminGpsPunchGettingAllState extends AdminGpsPunchState {}

final class AdminGpsPunchGotAllState extends AdminGpsPunchState {}

final class AdminGpsPunchGotAllErrorState extends AdminGpsPunchState {
  final String msg;

  AdminGpsPunchGotAllErrorState({required this.msg});
}

final class AdminGpsPunchSearchState extends AdminGpsPunchState {}

final class AdminGpsPunchDateChangedState extends AdminGpsPunchState {}

final class AdminGpsPunchApprovedPunchState extends AdminGpsPunchState {
  final String msg = "Gps Punch Approved Successfully";
}

final class AdminGpsPunchRejectedPunchState extends AdminGpsPunchState {
  final String msg = "Gps Punch Rejected Successfully";
}

final class AdminGpsPunchHandlePunchErrorState extends AdminGpsPunchState {
  final String msg;

  AdminGpsPunchHandlePunchErrorState({required this.msg});
}

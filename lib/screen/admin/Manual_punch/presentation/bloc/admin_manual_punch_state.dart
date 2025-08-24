part of 'admin_manual_punch_bloc.dart';

sealed class AdminManualPunchState {}

final class AdminManualPunchInitialState extends AdminManualPunchState {}

final class AdminManualPunchGettingAllEmployeesState
    extends AdminManualPunchState {}

final class AdminManualPunchGotAllEmployeesErrorState
    extends AdminManualPunchState {
  final String msg;

  AdminManualPunchGotAllEmployeesErrorState({required this.msg});
}

final class AdminManualPunchGotAllEmployeesSuccessState
    extends AdminManualPunchState {}

final class AdminManualPunchInsertPunchState extends AdminManualPunchState {}

final class AdminManualPunchPunchFieldErrorState extends AdminManualPunchState {
  final String msg;

  AdminManualPunchPunchFieldErrorState({required this.msg});
}

final class AdminManualPunchSearchState extends AdminManualPunchState {}

final class AdminManualPunchPunchSavingState extends AdminManualPunchState {}

final class AdminManualPunchPunchSaveSuccessState
    extends AdminManualPunchState {
  final String msg = "Manual Punch Done Successfully";
}

final class AdminManualPunchPunchSaveErrorState extends AdminManualPunchState {
  final String msg;

  AdminManualPunchPunchSaveErrorState({required this.msg});
}

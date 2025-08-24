part of 'admin_leave_bloc.dart';

sealed class AdminLeaveState {}

final class AdminLeaveInitialState extends AdminLeaveState {}

final class AdminLeaveLoadingState extends AdminLeaveState {}

final class AdminLeaveLoadedErrorState extends AdminLeaveState {
  final String msg;

  AdminLeaveLoadedErrorState({required this.msg});
}

final class AdminLeaveLoadedState extends AdminLeaveState {}

final class AdminLeaveSearchState extends AdminLeaveState {}

final class AdminLeaveTabIndexChangedState extends AdminLeaveState {}

final class AdminHandleLeaveState extends AdminLeaveState {
  final String msg;

  AdminHandleLeaveState({
    required this.msg,
  });
}

final class AdminHandleLeaveErrorState extends AdminLeaveState {
  final String msg;
  AdminHandleLeaveErrorState({
    required this.msg,
  });
}

final class AdminLeaveGettingAllEmployeeState extends AdminLeaveState {}

final class AdminLeaveGotAllEmployeeErrorState extends AdminLeaveState {
  final String msg;

  AdminLeaveGotAllEmployeeErrorState({required this.msg});
}

final class AdminLeaveGotAllEmployeeSuccessState extends AdminLeaveState {}

final class AdminLeaveGettingAllLeaveTypeState extends AdminLeaveState {}

final class AdminLeaveGotAllLeaveTypeErrorState extends AdminLeaveState {
  final String msg;

  AdminLeaveGotAllLeaveTypeErrorState({required this.msg});
}

final class AdminLeaveGotAllLeaveTypeSuccessState extends AdminLeaveState {}

final class AdminLeaveDateAssingState extends AdminLeaveState {}

final class AdminLeaveFieldErrorState extends AdminLeaveState {
  final String msg;

  AdminLeaveFieldErrorState({required this.msg});
}

final class AdminLeaveApplyLeaveErrorState extends AdminLeaveState {
  final String msg;

  AdminLeaveApplyLeaveErrorState({required this.msg});
}

final class AdminLeaveApplyLeaveSuccessState extends AdminLeaveState {
  final String msg;

  AdminLeaveApplyLeaveSuccessState({required this.msg});
}

final class AdminLeaveApplyingState extends AdminLeaveState {}

final class AdminLeaveClearVariableState extends AdminLeaveState {}

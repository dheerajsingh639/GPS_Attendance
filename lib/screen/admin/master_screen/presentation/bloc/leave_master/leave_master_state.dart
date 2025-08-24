part of 'leave_master_bloc.dart';

sealed class LeaveMasterState {}

final class LeaeveMasterInitialState extends LeaveMasterState {}

final class LeaveMasterGettingLeaveState extends LeaveMasterState {}

final class LeaveMasterGotLeaveErrorState extends LeaveMasterState {
  final String msg;

  LeaveMasterGotLeaveErrorState({required this.msg});
}

final class LeaveMasterGotLeaveSuccessState extends LeaveMasterState {}

final class LeaveMasterClearVariableState extends LeaveMasterState {}

final class LeaveMasterCheckBoxChangedState extends LeaveMasterState {}

final class LeaveMasterFieldErrorState extends LeaveMasterState {
  final String msg;

  LeaveMasterFieldErrorState({required this.msg});
}

final class LeaveMasterSavingState extends LeaveMasterState {}

final class LeaveMasterSaveErrorState extends LeaveMasterState {
  final String msg;

  LeaveMasterSaveErrorState({required this.msg});
}

final class LeaveMasterSaveSuccessState extends LeaveMasterState {
  final String msg;

  LeaveMasterSaveSuccessState({required this.msg});
}

final class LeaveMasterEditClickedState extends LeaveMasterState {}

final class LeaveMasterDeleteErrorState extends LeaveMasterState {
  final String msg;

  LeaveMasterDeleteErrorState({required this.msg});
}

final class LeaveMasterDeleteSuccessState extends LeaveMasterState {
  final String msg = "Deleted SuccessFully";
}

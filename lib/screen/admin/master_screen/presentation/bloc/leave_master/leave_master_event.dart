part of 'leave_master_bloc.dart';

sealed class LeaveMasterEvent {}

final class LeaveMasterGetAllLeaveEvent extends LeaveMasterEvent {}

final class LeaveMasterClearVariableEvent extends LeaveMasterEvent {}

final class LeaveMasterCheckBoxChangedEvent extends LeaveMasterEvent {
  final int number;

  LeaveMasterCheckBoxChangedEvent({required this.number});
}

final class LeaveMasterSaveClickedEvent extends LeaveMasterEvent {}

final class LeaveMasterEditClickedEvent extends LeaveMasterEvent {
  final dynamic data;

  LeaveMasterEditClickedEvent({required this.data});
}

final class LeaveMasterDeleteClickedEvent extends LeaveMasterEvent {
  final int id;

  LeaveMasterDeleteClickedEvent({required this.id});
}

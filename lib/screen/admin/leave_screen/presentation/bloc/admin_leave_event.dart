part of 'admin_leave_bloc.dart';

sealed class AdminLeaveEvent {}

final class AdminGetAllLeaveEvent extends AdminLeaveEvent {
  final int type;

  AdminGetAllLeaveEvent({required this.type});
}

final class AdminLeaveSearchEvent extends AdminLeaveEvent {}

final class AdminLeaveTabIndexChangedEvent extends AdminLeaveEvent {
  final int index;

  AdminLeaveTabIndexChangedEvent({required this.index});
}

final class AdminHandleLeaveEvent extends AdminLeaveEvent {
  final int num;
  final int id;

  AdminHandleLeaveEvent({required this.num, required this.id});
}

final class AdminLeaveGetAllEmployeeEvent extends AdminLeaveEvent {}

final class AdminLeaveGetAllLeaveTypeEvent extends AdminLeaveEvent {}

final class AdminLeaveDateAssingEvent extends AdminLeaveEvent {
  final int num;
  final DateTime date;

  AdminLeaveDateAssingEvent({required this.num, required this.date});
}

final class AdminLeaveApplyLeaveEvent extends AdminLeaveEvent {}

final class AdminLeaveClearVariableEvent extends AdminLeaveEvent {}

part of 'admin_manual_punch_bloc.dart';

sealed class AdminManualPunchEvent {}

final class AdminManualPunchGetAllEmployeesEvent
    extends AdminManualPunchEvent {}

final class AdminManualPunchInsertPunchEvent extends AdminManualPunchEvent {
  final dynamic data;

  AdminManualPunchInsertPunchEvent({required this.data});
}

final class AdminManualPunchInsertPunchDateClickedEvent
    extends AdminManualPunchEvent {
  final DateTime date;

  AdminManualPunchInsertPunchDateClickedEvent({required this.date});
}

final class AdminManualPunchInsertPunchTimeClickedEvent
    extends AdminManualPunchEvent {
  final int num;
  final String time;

  AdminManualPunchInsertPunchTimeClickedEvent(
      {required this.num, required this.time});
}

final class AdminManualPunchInsertPunchClickedEvent
    extends AdminManualPunchEvent {}

final class AdminManualPunchSearchEvent extends AdminManualPunchEvent {}

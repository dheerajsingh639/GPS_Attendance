part of 'admin_gps_punch_bloc.dart';

sealed class AdminGpsPunchEvent {}

final class AdminGpsPunchDateSelectedEvent extends AdminGpsPunchEvent {
  final DateTime date;

  AdminGpsPunchDateSelectedEvent({required this.date});
}

final class AdminGpsPunchGetClickedEvent extends AdminGpsPunchEvent {}

final class AdminGpsPunchGetAllEvent extends AdminGpsPunchEvent {}

final class AdminGpsPunchSearchEvent extends AdminGpsPunchEvent {}

final class AdminGpsPunchDateIncrementEvent extends AdminGpsPunchEvent {}

final class AdminGpsPunchDateDecrementEvent extends AdminGpsPunchEvent {}

final class AdminGpsPunchHandlePunchEvent extends AdminGpsPunchEvent {
  final bool isApproved;
  final int id;

  AdminGpsPunchHandlePunchEvent({required this.isApproved, required this.id});
}

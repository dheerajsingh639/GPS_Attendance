part of 'admin_gps_tracker_bloc.dart';

sealed class AdminGpsTrackerEvent {}

final class AdminGpsTrackerGetAllEvent extends AdminGpsTrackerEvent {}

final class AdminGpsTrackerSearchEvent extends AdminGpsTrackerEvent {}

final class AdminGpsTrackerUpdateGpsTrackerEvent extends AdminGpsTrackerEvent {
  final dynamic data;
  final int index;

  AdminGpsTrackerUpdateGpsTrackerEvent(
      {required this.data, required this.index});
}

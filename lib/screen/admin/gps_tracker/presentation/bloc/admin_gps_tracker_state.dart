part of 'admin_gps_tracker_bloc.dart';

sealed class AdminGpsTrackerState {}

final class AdminGpsTrackerInitialState extends AdminGpsTrackerState {}

final class AdminGpsTrackerGettingState extends AdminGpsTrackerState {}

final class AdminGpsTrackerGotErrorState extends AdminGpsTrackerState {
  final String msg;

  AdminGpsTrackerGotErrorState({required this.msg});
}

final class AdminGpsTrackerGotSuccessState extends AdminGpsTrackerState {}

final class AdminGpsTrackerUpdateErrorState extends AdminGpsTrackerState {
  final String msg;

  AdminGpsTrackerUpdateErrorState({required this.msg});
}

final class AdminGpsTrackerUpdateSuccessState extends AdminGpsTrackerState {}

final class AdminGpsTrackerSearchState extends AdminGpsTrackerState {}

part of 'mark_attendance_bloc.dart';

@immutable
sealed class MarkAttendanceState {}

final class MarkAttendanceInitial extends MarkAttendanceState {}

final class MarkAttendanceLoading extends MarkAttendanceState {}

class MarkAttendanceSuccess extends MarkAttendanceState {
  final String response;
  final String? address;
  final String? latitude;
  final String? longitude;
  final String? remark;
  final String? attendanceMode;

  MarkAttendanceSuccess(
    this.response, {
    this.address,
    this.latitude,
    this.longitude,
    this.remark,
    this.attendanceMode
  });
}

class MarkAttendanceFailure extends MarkAttendanceState {
  final String error;

  MarkAttendanceFailure(this.error);
}

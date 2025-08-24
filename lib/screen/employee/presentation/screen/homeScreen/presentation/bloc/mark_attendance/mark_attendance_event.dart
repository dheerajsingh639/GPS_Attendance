part of 'mark_attendance_bloc.dart';

@immutable
sealed class MarkAttendanceEvent {}

class SubmitAttendanceEvent extends MarkAttendanceEvent {
  final String latitude;
  final String longitude;
  final String address;
  final String dateTime;
  final String selectedImage;
  final String remark;
  final String remark2;
  final bool isGpsAttendance;

  SubmitAttendanceEvent(
      {required this.latitude,
      required this.longitude,
      required this.address,
      required this.dateTime,
      required this.selectedImage,
      required this.remark,
      required this.remark2,
      required this.isGpsAttendance});
}

class UploadPendingAttendanceEvent extends MarkAttendanceEvent {}

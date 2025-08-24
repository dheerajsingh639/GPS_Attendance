class EmployeeAttendanceModel {
  final String date;
  final String inTime;
  final String outTime;
  final String status;
  final String workingHours;

  EmployeeAttendanceModel(
      {required this.date,
      required this.inTime,
      required this.workingHours,
      required this.outTime,
      required this.status});

}


class EmployeeDailyReportsModel {
  final String employeeCode;
  final String employeeName;
  String? status;
  String? daysRemaining;
  String? phoneNumber;
  String? inTime;
  String? outTime;
  String? hoursWorks;

  EmployeeDailyReportsModel(
      {required this.employeeCode,
      required this.employeeName,
      this.status,
      this.daysRemaining,
      this.phoneNumber,
      this.inTime,
      this.outTime,
      this.hoursWorks});
}

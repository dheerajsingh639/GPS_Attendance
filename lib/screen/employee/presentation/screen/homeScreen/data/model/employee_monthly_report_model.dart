class EmployeeMonthlyReportModel {
  final String employeeCode;
  final String employeeName;
  final String inTime;
  final String outTime;
  final String status;
  final String hoursWorked;

  EmployeeMonthlyReportModel(
      {required this.employeeCode,
      required this.employeeName,
      required this.inTime,
      required this.outTime,
      required this.status,
      required this.hoursWorked});
}

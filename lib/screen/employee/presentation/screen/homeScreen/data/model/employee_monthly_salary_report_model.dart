class EmployeeMonthlySalaryReportModel {
  final String employeeCode;
  final String employeeName;
  final String present;
  final String absent;
  final String wo;
  final String hld;
  final String leave;
  final String salary;

  EmployeeMonthlySalaryReportModel(
      {required this.employeeCode,
      required this.employeeName,
      required this.present,
      required this.absent,
      required this.wo,
      required this.hld,
      required this.leave,
      required this.salary});
}

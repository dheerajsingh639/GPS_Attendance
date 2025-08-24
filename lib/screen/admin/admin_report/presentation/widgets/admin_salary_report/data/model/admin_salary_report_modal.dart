class AdminSalaryReportModal {
  final String employeeCode;
  final String employeeName;
  final String present;
  final String absent;
  final String status;
  final String salary;

  AdminSalaryReportModal(
      {required this.employeeCode,
      required this.employeeName,
      required this.present,
      required this.absent,
      required this.status,
      required this.salary});
}

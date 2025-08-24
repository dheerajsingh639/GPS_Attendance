class AdminDailyPresentModal {
  final String employeeCode;
  final String employeeName;
  final String? inTime;
  final String? outTime;
  final String? status;
  final String? hoursWorks;

  AdminDailyPresentModal(
      {required this.employeeCode,
      required this.employeeName,
      this.inTime,
      this.outTime,
      this.status,
      this.hoursWorks});
}

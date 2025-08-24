class AdminManualPunchInsertModel {
  final String loginName;
  final String employeeCode;
  final String id;
  final String date;
  final String inTime;
  final String outTime;

  AdminManualPunchInsertModel(
      {required this.loginName,
      required this.employeeCode,
      required this.id,
      required this.date,
      required this.inTime,
      required this.outTime});
}

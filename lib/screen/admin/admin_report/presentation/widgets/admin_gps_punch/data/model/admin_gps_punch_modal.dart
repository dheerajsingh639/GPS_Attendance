class AdminGpsPunchModal {
  final String loginName;
  final String employeeCode;
  final String? entryDate;
  final String? punchId;
  final int? status;

  AdminGpsPunchModal(
      {required this.loginName,
      required this.employeeCode,
      this.entryDate,
      this.punchId,
      this.status});
}

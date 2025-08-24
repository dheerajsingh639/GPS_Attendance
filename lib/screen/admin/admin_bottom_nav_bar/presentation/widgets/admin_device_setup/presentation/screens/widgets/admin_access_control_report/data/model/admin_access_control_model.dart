class AdminAccessControlModel {
  final String loginName;
  final String userName;
  final String serialNo;
  final String modelNo;
  final int empId;
  final String validityStart;
  final String validityEnd;

  AdminAccessControlModel(
      {required this.loginName,
      required this.userName,
      required this.serialNo,
      required this.modelNo,
      required this.empId,
      required this.validityStart,
      required this.validityEnd});
}

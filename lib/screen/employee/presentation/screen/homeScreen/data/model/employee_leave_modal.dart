class EmployeeLeaveModal {
  final String username;
  final String loginName;
  final String leaveCode;
  final String leaveDuration;
  final String fromDate;
  final String toDate;
  final String reason;

  EmployeeLeaveModal(
      {required this.username,
      required this.loginName,
      required this.leaveCode,
      required this.leaveDuration,
      required this.fromDate,
      required this.toDate,
      required this.reason});
}

class EmployeeLeaveRecordModel {
  final double total;
  final double used;
  final double balance;
  final String leaveType;

  EmployeeLeaveRecordModel(
      {required this.total,
      required this.used,
      required this.balance,
      required this.leaveType});
}

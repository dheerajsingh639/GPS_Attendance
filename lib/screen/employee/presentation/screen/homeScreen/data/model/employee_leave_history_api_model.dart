class EmployeeLeaveHistoryApiModel {
  final String coorperateId;
  final String userName;
  final String fromDate;
  final String toDate;

  EmployeeLeaveHistoryApiModel(
      {required this.coorperateId,
      required this.userName,
      required this.fromDate,
      required this.toDate});
}

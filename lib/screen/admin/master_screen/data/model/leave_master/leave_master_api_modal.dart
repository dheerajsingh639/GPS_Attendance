class LeaveMasterApiModal {
  final String loginName;
  final String employeeCode;
  final String? id;
  final String leaveCode;
  final String leaveName;
  final String weekOff;
  final String isHoliday;
  final String isPaid;
  final String accrualType;
  final String isAccrual;

  LeaveMasterApiModal(
      {required this.loginName,
      required this.employeeCode,
      required this.id,
      required this.leaveCode,
      required this.leaveName,
      required this.weekOff,
      required this.isHoliday,
      required this.isPaid,
      required this.accrualType,
      required this.isAccrual});
}

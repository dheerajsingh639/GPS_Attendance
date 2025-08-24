class EmployeeMasterEmployeeModal {
  final String loginName;
  final String userName;
  final int? id;
  final String employeeCode;
  final String cardNo;
  final String employeeName;
  final int companyId;
  final int branchId;
  final int deptId;
  final int desigId;
  final int shiftId;
  final String shiftCode;
  final String firstoffDay;
  final String secondoffDayType;
  final String secondoffDay;
  final int halfDayShiftId;
  final String secondWeekOffDays;
  final int policyId;
  final String allowNotification;
  final int activeGeo;
  final String branchAccess;
  final String phoneNumber;
  final int basicSalary;
  final String attendanceMode;

  EmployeeMasterEmployeeModal(
      {required this.loginName,
      required this.userName,
      this.id,
      required this.employeeCode,
      required this.cardNo,
      required this.employeeName,
      required this.companyId,
      required this.branchId,
      required this.deptId,
      required this.desigId,
      required this.shiftId,
      required this.shiftCode,
      required this.firstoffDay,
      required this.secondoffDayType,
      required this.secondoffDay,
      required this.halfDayShiftId,
      required this.secondWeekOffDays,
      required this.policyId,
      required this.allowNotification,
      required this.activeGeo,
      required this.branchAccess,
      required this.phoneNumber,
      required this.basicSalary, required this.attendanceMode});
}

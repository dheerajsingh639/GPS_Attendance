class DepartmentMasterApiModel {
  final String loginName;
  final String employeeCode;
  final int? id;
  final String deptName;
  final String deptDescription;

  DepartmentMasterApiModel(
      {required this.loginName,
      required this.employeeCode,
      this.id,
      required this.deptName,
      required this.deptDescription});
}

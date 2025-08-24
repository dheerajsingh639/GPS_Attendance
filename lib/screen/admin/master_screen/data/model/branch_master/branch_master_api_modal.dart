class BranchMasterApiModal {
  final String loginName;
  final String employeeCode;
  final String? id;
  final String companyName;
  final String branchName;
  final String address;
  final String phone;
  final String email;
  final String lat;
  final String long;
  final String area;
  final String chk;

  BranchMasterApiModal(
      {required this.loginName,
      required this.employeeCode,
      this.id,
      required this.companyName,
      required this.branchName,
      required this.address,
      required this.phone,
      required this.email,
      required this.lat,
      required this.long,
      required this.area,
      required this.chk});
}

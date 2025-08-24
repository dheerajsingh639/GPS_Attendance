class CompanyMasterInsertCompanyModel {
  final String loginName;
  final String userName;
  final String? companyId;
  final String companyName;
  final String address;
  final String phone;

  CompanyMasterInsertCompanyModel(
      {required this.loginName,
      required this.userName,
      this.companyId,
      required this.companyName,
      required this.address,
      required this.phone});
}

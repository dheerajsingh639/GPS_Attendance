class AdminChangePasswordModel {
  final String loginName;
  final String userName;
  final String oldPassword;
  final String employeeName; // 👈 new
  final String newPassword;
  final String userType;

  AdminChangePasswordModel(
      {required this.loginName,
      required this.userName,
      required this.employeeName,
      required this.oldPassword,
      required this.newPassword,
      required this.userType});
}

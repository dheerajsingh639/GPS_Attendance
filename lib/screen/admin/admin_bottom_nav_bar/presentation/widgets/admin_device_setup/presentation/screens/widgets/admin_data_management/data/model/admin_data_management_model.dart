class AdminDataManagementModel {
  final String? loginName;
  final String? userName;
  final String? deviceModelNo;
  final String? serialNo;
  final String? fromDate;
  final String? toDate;
  final int? status;

  AdminDataManagementModel(
      {this.loginName,
      this.userName,
      this.deviceModelNo,
      this.serialNo,
      this.fromDate,
      this.toDate,
      this.status});
}

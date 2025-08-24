class MachineMasterAddDeviceModel {
  final String loginName;
  final String employeeCode;
  final String? id;
  final String machineNo;
  final String deviceSerialNo;
  final String mode;
  final String deviceModel;
  final String branch;
  final String deviceName;
  final String srnoForsynchronizationEnrollment;
  final String devicePort;
  final String timeZone;

  MachineMasterAddDeviceModel({
    required this.loginName,
    required this.employeeCode,
    this.id,
    required this.machineNo,
    required this.deviceSerialNo,
    required this.mode,
    required this.deviceModel,
    required this.branch,
    required this.deviceName,
    required this.srnoForsynchronizationEnrollment,
    required this.devicePort,
    required this.timeZone,
  });
}

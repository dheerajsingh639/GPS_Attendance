class OfficeTimePolicyApiModal {
  final String loginName;
  final String employeeCode;
  final String? id;
  final String policyName;
  final String lateHour;
  final String earlyHour;
  final String presentHour;
  final String halfDayWorkHour;
  final String requiredPunch;
  final String singlePunchValue;
  final String noofLateInAMonth;
  final String markIfLate;
  final String lateTime;
  final String ignoreOtSetting;
  final String lateSettingEnable;
  final String enableShowLunchAsOT;

  OfficeTimePolicyApiModal(
      {required this.loginName,
      required this.employeeCode,
      required this.id,
      required this.policyName,
      required this.lateHour,
      required this.earlyHour,
      required this.presentHour,
      required this.halfDayWorkHour,
      required this.requiredPunch,
      required this.singlePunchValue,
      required this.noofLateInAMonth,
      required this.markIfLate,
      required this.lateTime,
      required this.ignoreOtSetting,
      required this.lateSettingEnable,
      required this.enableShowLunchAsOT});
}

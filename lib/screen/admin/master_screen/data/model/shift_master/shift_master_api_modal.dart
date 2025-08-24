class ShiftMasterApiModal {
  final String loginName;
  final String employeeCode;
  final String? id;
  final String shiftCode;
  final String startTime;
  final String endTime;
  final String duration;
  final String isNightShift;
  final String firstWeeklyOff;
  final String secondWeeklyOff;
  final String secondWOType;
  final String halfDayShift;
  final String secondWeekOffDays;
  final String removeDuplicatePunch;
  final String maxEarlyHourAllow;
  final String maxOTAllow;
  final String noofPresentforWeeklyOff;
  final String oTCalculation;
  final String workingCalculation;
  final String singlePunchPolicy;
  final String aAA;
  final String lWOL;

  ShiftMasterApiModal(
      {required this.loginName,
      required this.employeeCode,
      this.id,
      required this.shiftCode,
      required this.startTime,
      required this.endTime,
      required this.duration,
      required this.isNightShift,
      required this.firstWeeklyOff,
      required this.secondWeeklyOff,
      required this.secondWOType,
      required this.halfDayShift,
      required this.secondWeekOffDays,
      required this.removeDuplicatePunch,
      required this.maxEarlyHourAllow,
      required this.maxOTAllow,
      required this.noofPresentforWeeklyOff,
      required this.oTCalculation,
      required this.workingCalculation,
      required this.singlePunchPolicy,
      required this.aAA,
      required this.lWOL});
}

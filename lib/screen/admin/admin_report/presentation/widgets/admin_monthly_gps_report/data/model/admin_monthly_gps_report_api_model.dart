class AdminMonthlyGpsReportApiModel {
  final String image;
  final String empCode;
  final String dept;
  final String designation;
  final String name;
  final String lat;
  final String long;
  final String? location;
  final String time;
  final String? remark;
  final String date;
  final String? workingTime;
  final String? totalDistance;
  final String? convienceAmt;

  AdminMonthlyGpsReportApiModel(
      {required this.image,
      required this.empCode,
      required this.dept,
      required this.designation,
      required this.name,
      required this.lat,
      required this.long,
      required this.location,
      required this.time,
      this.remark,
      required this.date,
      required this.workingTime,
      required this.totalDistance,
      required this.convienceAmt});
}

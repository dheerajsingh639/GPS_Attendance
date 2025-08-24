import 'package:hive_flutter/hive_flutter.dart';
part 'employee_db_function_model.g.dart';

@HiveType(typeId: 1)
class EmployeeDbFunctionModel {
  @HiveField(0)
  final String latitude;
  @HiveField(1)
  final String longitude;
  @HiveField(2)
  String address;
  @HiveField(3)
  final String date;
  @HiveField(4)
  final String remark;
  @HiveField(5)
  final String photo;
  @HiveField(6)
  final String remark2;

  EmployeeDbFunctionModel(
      {required this.latitude,
      required this.longitude,
      required this.address,
      required this.date,
      required this.remark2,
      required this.remark,
      required this.photo});
}

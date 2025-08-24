import 'package:hive_flutter/hive_flutter.dart';
part 'admin_notification_model.g.dart';

@HiveType(typeId: 0)
class AdminNotificationModel {
  @HiveField(0)
  final String index;
  @HiveField(1)
  final String title;
  @HiveField(2)
  final String subTitle;
  @HiveField(3)
  final String date;
  @HiveField(4)
  bool isRead;

  AdminNotificationModel(
      {required this.index,
      required this.title,
      required this.subTitle,
      required this.date,
      required this.isRead});
}

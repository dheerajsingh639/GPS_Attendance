import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_notification/data/model/admin_notification_model.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AdminNotificationDbFunctions extends ChangeNotifier {
  AdminNotificationDbFunctions._internal();
  static AdminNotificationDbFunctions instance =
      AdminNotificationDbFunctions._internal();
  factory AdminNotificationDbFunctions() {
    return instance;
  }

  static var _box;

  static const String key = "appPaused";
  static ValueNotifier<List<AdminNotificationModel>> notificationList =
      ValueNotifier([]);
  static final _boxName =
      "${AppConstants.employeeLoginName?.toUpperCase()}-${AppConstants.employeeCode?.toUpperCase()}";

  static initiliaseDb() async {
    await Hive.initFlutter();
    if (!Hive.isAdapterRegistered(AdminNotificationModelAdapter().typeId)) {
      Hive.registerAdapter(AdminNotificationModelAdapter());
      _box = await Hive.openBox(_boxName);
    } else {
      _box = await Hive.openBox(_boxName);
    }
  }

  getAllNotification() async {
    var _box = await Hive.openBox(_boxName);
    ////print("ithano = ${_box.values.toList().cast<AdminNotificationModel>()}");
    notificationList.value =
        _box.values.toList().cast<AdminNotificationModel>();
    notificationList.notifyListeners();
    return _box.values.toList().cast<AdminNotificationModel>();
  }

  addNotification(AdminNotificationModel val) async {
    await _box.put(val.index, val);
    await _box.flush();
    ////print(
    // "ithan adym illath = ${_box.values.toList().cast<AdminNotificationModel>()}");

    ////print("add Ayi");
  }

  addBackgroundNotification(AdminNotificationModel val) async {
    // final shared = await SharedPreferences.getInstance();
    // final notificationList = shared.getStringList(key);

    // String data =
    //     "${val.index},${val.title},${val.subTitle},${val.date},${val.isRead}";
    // ////print("after joining = $data");
    // ////print("after joining = ${DateTime.now().millisecondsSinceEpoch}");
    // if (notificationList == null || notificationList.isEmpty) {
    //   shared.setStringList(key, [data]);
    // } else {
    //   shared.setStringList(key, notificationList);
    // }

    // ////print("add from bg ");
    // getBgNotification();

    await initiliaseDb();
    await _box.put(val.index, val);
    //log("ithano  add ayye= ${_box.values.toList().cast<AdminNotificationModel>()}");
    // var _box2 = await Hive.openBox(_boxName);
    //log("ithan db il illath = ${_box2.values.toList().cast<AdminNotificationModel>()}");

    ////print("add from background");
  }

  getBgNotification() async {
    final shared = await SharedPreferences.getInstance();
    final notificationList = shared.getStringList(key);
    ////print("shared pre=$notificationList");
    return notificationList;
  }

  updateNotification(AdminNotificationModel val) async {
    val.isRead = true;
    await _box.put(val.index, val);
    ////print("update Ayi");
  }

  deleteAllNotification() async {
    await _box.clear();
  }
}

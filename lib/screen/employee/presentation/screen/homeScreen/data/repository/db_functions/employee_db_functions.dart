import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/db_model/employee_db_function_model.dart';
import 'package:hive_flutter/hive_flutter.dart';

class EmployeeDbFunctions {
  EmployeeDbFunctions._internal();
  static final EmployeeDbFunctions instance = EmployeeDbFunctions._internal();
  factory EmployeeDbFunctions() => instance;

  static const String boxName = "location";
  static Box<EmployeeDbFunctionModel>? _box;

  /// Call this once during app startup
  static Future<void> initiliaseDb() async {
    await Hive.initFlutter();

    if (!Hive.isAdapterRegistered(EmployeeDbFunctionModelAdapter().typeId)) {
      Hive.registerAdapter(EmployeeDbFunctionModelAdapter());
    }

    _box ??= await Hive.openBox<EmployeeDbFunctionModel>(boxName);
  }

  Future<void> addLocation(EmployeeDbFunctionModel val) async {
    await _ensureDbReady();
    await _box!.put(val.date, val);
  }

  Future<List<EmployeeDbFunctionModel>> getAllLocation() async {
    await _ensureDbReady();
    return _box!.values.toList();
  }

  Future<void> deletePending(String key) async {
    await _ensureDbReady();
    await _box!.delete(key);
  }

  Future<void> _ensureDbReady() async {
    if (_box == null || !_box!.isOpen) {
      _box = await Hive.openBox<EmployeeDbFunctionModel>(boxName);
    }
  }
}

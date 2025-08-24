import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class EmployeePhotoResponse {
  final String userPhotoBase64;
  final String minutes;
  final String lat1;
  final String log1;
  final String area1;
  final String chk1;
  final String area2;
  final String lat2;
  final String log2;
  final String area3;
  final String lat3;
  final String log3;
  final String area4;
  final String lat4;
  final String log4;
  final String area5;
  final String lat5;
  final String log5;
  final String attendanceMode;

  EmployeePhotoResponse({
    required this.userPhotoBase64,
    required this.minutes,
    required this.lat1,
    required this.log1,
    required this.area1,
    required this.chk1,
    required this.area2,
    required this.lat2,
    required this.log2,
    required this.area3,
    required this.lat3,
    required this.log3,
    required this.area4,
    required this.lat4,
    required this.log4,
    required this.area5,
    required this.lat5,
    required this.log5,
    required this.attendanceMode,
  });

  factory EmployeePhotoResponse.fromJson(Map<String, dynamic> json) {
    return EmployeePhotoResponse(
      userPhotoBase64: json['User_Photo_Base64'],
      minutes: json['minuts'],
      lat1: json['lat1'],
      log1: json['log1'],
      area1: json['Arera1'],
      chk1: json['chk1'],
      area2: json['Arera2'],
      lat2: json['lat2'],
      log2: json['log2'],
      area3: json['Arera3'],
      lat3: json['lat3'],
      log3: json['log3'],
      area4: json['Arera4'],
      lat4: json['lat4'],
      log4: json['log4'],
      area5: json['Arera5'],
      lat5: json['lat5'],
      log5: json['log5'],
      attendanceMode: json['AttendanceMode'] ?? "",
    );
  }

  static EmployeePhotoResponse getEmptyModel(){
    return EmployeePhotoResponse(
        userPhotoBase64: "",
        minutes: "",
        lat1: "",
        log1: "",
        area1: "",
        chk1: "",
        area2: "",
        lat2: "",
        log2: "",
        area3: "",
        lat3: "",
        log3: "",
        area4: "",
        lat4: "",
        log4: "",
        area5: "",
        lat5: "",
        log5: "",
        attendanceMode: ""
    );
  }

  static Future<EmployeePhotoResponse> getEmptyModelfrom()
  async {
    final prefs = await SharedPreferences.getInstance();

    String? encodedMap1 = prefs.getString('timeData');
    Map<String, dynamic> decodedMap =
    json.decode(prefs.getString('timeData').toString());

    return EmployeePhotoResponse.fromJson(decodedMap);

  }
}


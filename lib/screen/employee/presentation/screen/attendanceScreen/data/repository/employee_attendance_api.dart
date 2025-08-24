import 'dart:async';

import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/screen/employee/presentation/screen/attendanceScreen/data/model/employee_attendance_api_modal.dart';
import 'package:biometrics/screen/employee/presentation/screen/attendanceScreen/data/model/employee_attendance_model.dart';
import 'package:dio/dio.dart';
import 'package:xml/xml.dart' as xml;

class EmployeeAttendanceApi {

  static Future<dynamic> getEmployeeMonthlyAttendance(
      EmployeeAttendanceApiModal val) async {
    final String envolope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Employee_MonthlyAttendance xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.employeeId}</username>
      <Date1>${val.date}</Date1>
    </Employee_MonthlyAttendance>
  </soap:Body>
</soap:Envelope>
 ''';

    try {
      final response = await dio.post(
        "",
        data: envolope,
        options: Options(
          headers: {
            'Content-Type': 'text/xml; charset=utf-8',
            'SOAPAction': 'http://tempuri.org/Employee_MonthlyAttendance',
          },
          validateStatus: (status) => true,
        ),
      );

      List<EmployeeAttendanceModel> ret = [];

      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Employee_MonthlyAttendanceResult').first;
        final innerXml = resultNode.innerText;
        final innerDocument = xml.XmlDocument.parse(innerXml);

        for (var sharad in innerDocument.findAllElements('sharad')) {
          final date = sharad.findElements('DateOFFICE').first.text;
          final inTime = sharad.findElements('intime').first.text;
          final outTime = sharad.findElements('Outtime').first.text;
          final status = sharad.findElements('status').first.text;
          final hours = sharad.findElements('HoursWorked').first.text;

          final obj = EmployeeAttendanceModel(
            workingHours: hours,
            date: date,
            inTime: inTime,
            outTime: outTime,
            status: status,
          );
          ret.add(obj);
        }
        return ret;
      }

      return "Server error: ${response.statusCode}";
    } catch (e) {
      String errorMsg;
      if (e is DioError) {
        errorMsg = "Network issue. Please check your internet connection.";
      } else if (e is TimeoutException) {
        errorMsg = "Request timed out. Please try again.";
      } else if (e is FormatException) {
        errorMsg = "Invalid server response. Please contact support.";
      } else if (e is Exception) {
        errorMsg = "Unexpected error occurred.";
      } else {
        errorMsg = "Unknown error. Please contact support.";
      }
      return errorMsg;
    }
  }
}

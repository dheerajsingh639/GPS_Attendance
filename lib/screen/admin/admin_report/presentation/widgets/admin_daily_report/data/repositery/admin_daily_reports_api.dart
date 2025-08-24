import 'dart:async';
import 'dart:convert';

import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_daily_report/data/model/admin_daily_present_modal.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_daily_report/data/model/admin_daily_report_api_modal.dart';
import 'package:dio/dio.dart';
import 'package:xml/xml.dart' as xml;

class AdminDailyReportsApi {
  static Future<dynamic> getDailyPresent(AdminDailyReportApiModal val) async {
    final soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <DailyPresent xmlns="http://tempuri.org/">
      <loginname>${val.coorperateId}</loginname>
      <username>${val.userName}</username>
      <Date1>${val.date}</Date1>
    </DailyPresent>
  </soap:Body>
</soap:Envelope>
''';

    try {
      final response = await dio.post(
        '',
        data: soapEnvelope,
        options: Options(
          headers: {
            'Content-Type': 'text/xml; charset=utf-8',
            'SOAPAction': 'http://tempuri.org/DailyPresent',
          },
          validateStatus: (status) => true,
        ),
      );

      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document.findAllElements('DailyPresentResult').first;
        final innerXml = resultNode.innerText;

        //  Handle empty response
        if (innerXml.isEmpty) {
          return "No present records found for this date.";
        }

        final innerDocument = xml.XmlDocument.parse(innerXml);
        List<AdminDailyPresentModal> ret = [];

        for (var sharad in innerDocument.findAllElements("sharad")) {
          final empCode = sharad.findElements("EmpCode").isNotEmpty
              ? sharad.findElements("EmpCode").first.text
              : "";

          final empName = sharad.findElements("EmployeeName").isNotEmpty
              ? sharad.findElements("EmployeeName").first.text
              : "";

          final status = sharad.findElements("Status").isNotEmpty
              ? sharad.findElements("Status").first.text
              : "";

          final inTime = sharad.findElements("In1").isNotEmpty
              ? sharad.findElements("In1").first.text
              : "";

          final outTime = sharad.findElements("Out1").isNotEmpty
              ? sharad.findElements("Out1").first.text
              : "";

          final hoursWorks = sharad.findElements("HoursWorks").isNotEmpty
              ? sharad.findElements("HoursWorks").first.text
              : "";

          ret.add(AdminDailyPresentModal(
            employeeCode: empCode,
            employeeName: empName,
            status: status,
            inTime: inTime,
            outTime: outTime,
            hoursWorks: hoursWorks,
          ));
        }

        return ret;
      } else {
        return "Server error: ${response.statusCode}";
      }
    } on DioError {
      return "Network issue. Please check your internet connection.";
    } on TimeoutException {
      return "Request timed out. Please try again.";
    } on FormatException {
      return "Invalid response format from server.";
    } catch (e) {
      return "Unexpected error occurred: $e";
    }
  }

  static Future<dynamic> getDailyAbsent(AdminDailyReportApiModal val) async {
    final soapEnvelope = '''
<soap:Envelope xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <DailyAbsent xmlns="http://tempuri.org/">
      <loginname>${val.coorperateId}</loginname>
      <username>${val.userName}</username>
      <Date1>${val.date}</Date1>
    </DailyAbsent>
  </soap:Body>
</soap:Envelope>
''';

    try {
      final response = await dio.post(
        '',
        data: soapEnvelope,
        options: Options(
          headers: {
            'Content-Type': 'text/xml; charset=utf-8',
            'SOAPAction': 'http://tempuri.org/DailyAbsent',
          },
          validateStatus: (status) => true,
        ),
      );

      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document.findAllElements('DailyAbsentResult').first;
        final innerXml = resultNode.innerText;

        // Empty response check
        if (innerXml.isEmpty) {
          return "No absent records found for this date.";
        }

        final innerDocument = xml.XmlDocument.parse(innerXml);
        List<AdminDailyPresentModal> ret = [];

        for (var sharad in innerDocument.findAllElements("sharad")) {
          final empCode = sharad.findElements("EmpCode").isNotEmpty
              ? sharad.findElements("EmpCode").first.text
              : "";

          final empName = sharad.findElements("EmployeeName").isNotEmpty
              ? sharad.findElements("EmployeeName").first.text
              : "";

          final status = sharad.findElements("Status").isNotEmpty
              ? sharad.findElements("Status").first.text
              : "";

          final inTime = sharad.findElements("In1").isNotEmpty
              ? sharad.findElements("In1").first.text
              : "";

          final outTime = sharad.findElements("Out1").isNotEmpty
              ? sharad.findElements("Out1").first.text
              : "";

          final hoursWorks = sharad.findElements("HoursWorks").isNotEmpty
              ? sharad.findElements("HoursWorks").first.text
              : "";

          ret.add(AdminDailyPresentModal(
            employeeCode: empCode,
            employeeName: empName,
            status: status,
            inTime: inTime,
            outTime: outTime,
            hoursWorks: hoursWorks,
          ));
        }

        return ret;
      } else {
        return "Server error: ${response.statusCode}";
      }
    } on DioError {
      return "Network issue. Please check your internet connection.";
    } on TimeoutException {
      return "Request timed out. Please try again.";
    } on FormatException {
      return "Invalid response format from server.";
    } catch (e) {
      return "Unexpected error occurred: $e";
    }
  }

  static Future<dynamic> getDailyAttendance(AdminDailyReportApiModal val) async {
    final soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <DailyAttendance xmlns="http://tempuri.org/">
      <loginname>${val.coorperateId}</loginname>
      <username>${val.userName}</username>
      <Date1>${val.date}</Date1>
    </DailyAttendance>
  </soap:Body>
</soap:Envelope>
''';

    try {
      final response = await dio.post(
        '',
        data: soapEnvelope,
        options: Options(
          headers: {
            'Content-Type': 'text/xml; charset=utf-8',
            'SOAPAction': 'http://tempuri.org/DailyAttendance',
          },
          validateStatus: (status) => true,
        ),
      );

      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document.findAllElements('DailyAttendanceResult').first;
        final innerXml = resultNode.innerText;

        // If empty result from server
        if (innerXml.isEmpty) {
          return "No data found for this date.";
        }

        final innerDocument = xml.XmlDocument.parse(innerXml);
        List<AdminDailyPresentModal> ret = [];

        for (var sharad in innerDocument.findAllElements("sharad")) {
          final empCode = sharad.findElements("EmpCode");
          final empName = sharad.findElements("EmployeeName");

          final status = sharad.findElements("Status").isNotEmpty
              ? sharad.findElements("Status").first.text
              : "";

          final inTime = sharad.findElements("In1").isNotEmpty
              ? sharad.findElements("In1").first.text
              : "";

          final outTime = sharad.findElements("Out1").isNotEmpty
              ? sharad.findElements("Out1").first.text
              : "";

          final hoursWorks = sharad.findElements("HoursWorks").isNotEmpty
              ? sharad.findElements("HoursWorks").first.text
              : "";

          ret.add(AdminDailyPresentModal(
            employeeCode: empCode.isNotEmpty ? empCode.first.text : "",
            employeeName: empName.isNotEmpty ? empName.first.text : "",
            status: status,
            inTime: inTime,
            outTime: outTime,
            hoursWorks: hoursWorks,
          ));
        }

        return ret;
      } else {
        return "Server error: ${response.statusCode}";
      }
    } on DioError {
      return "Network issue. Please check your internet connection.";
    } on TimeoutException {
      return "Request timed out. Please try again.";
    } on FormatException {
      return "Invalid response from server.";
    } catch (e) {
      return "Unexpected error occurred: $e";
    }
  }

  static Future<List<AdminDailyPresentModal>> getDailyLate(AdminDailyReportApiModal val) async {
    final soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <DailyLateAttendance xmlns="http://tempuri.org/">
      <loginname>${val.coorperateId}</loginname>
      <username>${val.userName}</username>
      <Date1>${val.date}</Date1>
    </DailyLateAttendance>
  </soap:Body>
</soap:Envelope>
''';

    try {
      Response response = await dio.post(
        '',
        data: soapEnvelope,
        options: Options(
          headers: {
            'Content-Type': 'text/xml; charset=utf-8',
            'SOAPAction': 'http://tempuri.org/DailyLateAttendance',
          },
          validateStatus: (status) => true,
        ),
      );

      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document.findAllElements('DailyLateAttendanceResult').first;
        final innerXml = resultNode.innerText;

        final innerXmlList = jsonDecode(innerXml);
        List<AdminDailyPresentModal> ret = [];
        for (var data in innerXmlList) {
          ret.add(AdminDailyPresentModal(
            employeeCode: data["EmpCode"] ?? "",
            employeeName: data["EmployeeName"] ?? "",
            status: data["Status"] ?? "",
            hoursWorks: data["HoursWorks"] ?? "",
            inTime: data["In1"] ?? "",
            outTime: data["Out1"] ?? "",
          ));
        }
        return ret;
      }
    } catch (e) {
      ////print("error in daily Late: $e");
    }

    // Agar error ya empty ho to empty list return hamesha
    return [];
  }
}

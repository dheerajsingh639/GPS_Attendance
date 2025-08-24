import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/employee_leave_code_api_model.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/employee_leave_history_api_model.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/employee_leave_modal.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/get_me_model.dart';
import 'package:dio/dio.dart';
import 'package:xml2json/xml2json.dart';
import 'package:xml/xml.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/employee_daily_report_api_modal.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/employee_daily_reports_model.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/employee_gps_report_model.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/employee_gps_report_api_model.dart';

// import 'package:biometrics/screen/authentication/bottom_nav_bar/presentation/screen/homeScreen/data/model/employee_leave_modal.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/employee_leave_record_api_model.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/employee_leave_record_model.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/employee_monthly_report_model.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/employee_monthly_salary_report_api_model.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/employee_monthly_salary_report_model.dart';
import 'package:xml/xml.dart' as xml;

class EmployeeHomeScreenApi {
  static Future<dynamic> getLevaeCode(EmployeeLeaveCodeApiModel val) async {
    String soapEnvelope = '''
    <soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <GetleaveCode xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.empCode}</username>
    </GetleaveCode>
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
            'SOAPAction': 'http://tempuri.org/GetleaveCode',
          },
          validateStatus: (status) => true,
        ),
      );
      Xml2Json xml = Xml2Json();
      xml.parse(response.data);
      final result = jsonDecode(xml.toGData());

      ////print(
      // 'Leave code Response: ${result["soap\$Envelope"]["soap\$Body"]["GetleaveCodeResponse"]["GetleaveCodeResult"]["string"]}');
      return result["soap\$Envelope"]["soap\$Body"]["GetleaveCodeResponse"]
          ["GetleaveCodeResult"]["string"];
    } catch (e) {
      ////print('Error leave code: $e');
    }
  }

  static Future<bool> applyLeaveEmployee(EmployeeLeaveModal val) async {
    final String soapEnvelope = '''
     <soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
       <soap:Body>
         <LeaveApplyforEmployee xmlns="http://tempuri.org/">
           <loginname>${val.loginName}</loginname>
           <username>${val.username}</username>
           <leavecode>${val.leaveCode}</leavecode>
           <fromdate>${val.fromDate}</fromdate>
           <todate>${val.toDate}</todate>
           <reason>${val.reason}</reason>
         </LeaveApplyforEmployee>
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
            'SOAPAction': 'http://tempuri.org/LeaveApplyforEmployee',
          },
          validateStatus: (status) => true,
        ),
      );
      response;
      ////print('Leave Sent Response: $response');
      return true;
    } catch (e) {
      ////print('Error applying leave: $e');
      return false;
    }
  }

  static Future<MarkAttendanceResult> markGPSAttendance({
    required String latitude,
    required String userName,
    required String longitude,
    required String address,
    required String dateTime,
    required String remark,
    required String remark2,
    required String selectedImage,
  }) async {
    try {
      print(
          "remark1=$remark remark2=$remark2 username=$userName Address =$address  latlong=$latitude,$longitude image=$selectedImage");
      final String soapEnvelope = '''
    <soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
      <soap:Body>
        <MarkGpsAttendancewithPhotonew xmlns="http://tempuri.org/">
          <loginname>${AppConstants.employeeLoginName}</loginname>
          <username>$userName</username>
          <pwd>${AppConstants.password}</pwd>
          <lan>$latitude</lan>
          <log>$longitude</log>
          <Photo>$selectedImage</Photo>
          <Imei>string</Imei>
          <temp1>$address</temp1>
          <temp2>$dateTime</temp2>
          <remark1>$remark</remark1>
          <remark2>$remark2</remark2>
          <remark3>string</remark3>
        </MarkGpsAttendancewithPhotonew>
      </soap:Body>
    </soap:Envelope>
    ''';

      Response response = await dio.post(
        '',
        data: soapEnvelope,
        options: Options(
          headers: {
            'Content-Type': 'text/xml; charset=utf-8',
            'SOAPAction': 'http://tempuri.org/MarkGpsAttendancewithPhotonew',
          },
        ),
      );

      if (response.statusCode == 200) {
        final document = XmlDocument.parse(response.data);
        final result = document.findAllElements('string').first.text;
        return MarkAttendanceResult(success: true, address: result);
      } else {
        return MarkAttendanceResult(
            success: false,
            address: "",
            error: "Server returned ${response.statusCode}");
      }
    } catch (e) {
      String errorMsg;
      if (e is DioError) {
        errorMsg = "Network issue. Please check your internet connection.";
      } else if (e is TimeoutException) {
        errorMsg = "Request timed out. Please try again.";
      } else if (e is FormatException) {
        errorMsg = "Invalid server response. Please contact support.";
      } else {
        errorMsg = "Unexpected error occurred. Please try again.";
      }
      return MarkAttendanceResult(success: false, address: "", error: errorMsg);
    }
  }

  static void markLiveGPSAttendance({
    required String latitude,
    required String userName,
    required String longitude,
    required String address,
    required String dateTime,
    required String remark,
    required String remark2,
    required String selectedImage,
    required void Function(String result) onSuccess,
    required void Function(Object error)? onError,
  }) {
    Future(() async {
      try {
        print("""
========= Live Tracking API Request =========
UserName   : $userName
LoginName  : ${AppConstants.employeeLoginName}
Password   : ${AppConstants.password}
Latitude   : $latitude
Longitude  : $longitude
Address    : $address
DateTime   : $dateTime
Remark1    : $remark
Remark2    : $remark2
Image      : $selectedImage
=============================================
""");
        final String soapEnvelope = '''
        <soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
          <soap:Body>
              <liveTracking_Attendance xmlns="http://tempuri.org/">
                  <loginname>${AppConstants.employeeLoginName}</loginname>
                  <username>$userName</username>
                  <pwd>${AppConstants.password}</pwd>
                  <lan>$latitude</lan>
                  <log>$longitude</log>
                  <Photo></Photo>
                  <Imei>string</Imei>
                  <temp1>$address</temp1>
                  <temp2>$dateTime</temp2>
                  <remark1>Live Tracking</remark1>
                  <remark2>string</remark2>
                  <remark3>string</remark3>
              </liveTracking_Attendance>
          </soap:Body>
        </soap:Envelope>
      ''';

        Response response = await dio.post(
          '',
          data: soapEnvelope,
          options: Options(
            headers: {
              'Content-Type': 'text/xml; charset=utf-8',
              'SOAPAction': 'http://tempuri.org/liveTracking_Attendance',
            },
          ),
        );

        if (response.statusCode == 200) {
          final document = XmlDocument.parse(response.data);
          final result = document.findAllElements('string').first.text;
          onSuccess(result);
        } else {
          throw Exception('Error: ${response.statusCode} - ${response.data}');
        }
      } catch (e) {
        if (onError != null) {
          onError(e);
        } else {
          print("Unhandled error: $e");
        }
      }
    });
  }

  static getDailyReportPresent(EmployeeDailyReportApiModal val) async {
    ////print("date in present= ${val.date}");
    final String soapEnvelope = '''
    <soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <DailyPresent xmlns="http://tempuri.org/">
       <loginname>${val.loginName}</loginname>
       <username>${val.empCode}</username>
       <Date1>${val.date}</Date1>
    </DailyPresent>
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
            'SOAPAction': 'http://tempuri.org/DailyPresent',
          },
          validateStatus: (status) => true,
        ),
      );
      // //log("hello guys${response.data}");
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document.findAllElements('DailyPresentResult').first;
        final innerXml = resultNode.innerText;
        final innerDocument = xml.XmlDocument.parse(innerXml);
        EmployeeDailyReportsModel? ret;
        for (var sharad in innerDocument.findAllElements("sharad")) {
          final empCode = sharad.findElements("EmpCode");
          final empName = sharad.findElements("EmployeeName");
          final status = sharad.findElements("Status");
          String? inTime = sharad.findElements("In1").first.text;
          String? outTime = sharad.findElements("Out1").first.text;
          String? hoursWorks = sharad.findElements("HoursWorks").first.text;
          final daysRemaining = sharad.findElements("Daysremaining");
          final phone = sharad.findElements("PhoneNo");
          ret = EmployeeDailyReportsModel(
              employeeCode: empCode.first.text,
              employeeName: empName.first.text,
              status: status.first.text,
              daysRemaining: daysRemaining.first.text,
              inTime: inTime,
              outTime: outTime,
              hoursWorks: hoursWorks,
              phoneNumber: phone.first.text);
        }
        return ret;
      }
    } catch (e) {
      ////print('Error getting daily report : $e');
    }
  }

  static getDailyReportAbsent(EmployeeDailyReportApiModal val) async {
    ////print("date in Absent= ${val.date}");
    final String soapEnvelope = '''
    <soap:Envelope xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <DailyAbsent xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.empCode}</username>
        <Date1>${val.date}</Date1>
     </DailyAbsent>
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
            'SOAPAction': 'http://tempuri.org/DailyAbsent',
          },
          validateStatus: (status) => true,
        ),
      );

      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('DailyAbsentResponse').first;
        final innerXml = resultNode.innerText;
        final innerDocument = xml.XmlDocument.parse(innerXml);

        EmployeeDailyReportsModel? ret;
        for (var sharad in innerDocument.findAllElements("sharad")) {
          final empCode = sharad.findElements("EmpCode");

          final empName = sharad.findElements("EmployeeName");

          // final status = sharad.findElements("Status");
          String? inTime = sharad.findElements("in1").first.text;
          String? outTime = sharad.findElements("Out1").first.text;
          String? hoursWorks = sharad.findElements("HoursWorks").first.text;
          // final daysRemaining = sharad.findElements("Daysremaining");
          // final phone = sharad.findElements("PhoneNo");
          ret = EmployeeDailyReportsModel(
            employeeCode: empCode.first.text,
            employeeName: empName.first.text,
            // status: status.first.text,
            // daysRemaining: daysRemaining.first.text,
            inTime: inTime,
            outTime: outTime,
            hoursWorks: hoursWorks,
            // phoneNumber: phone.first.text
          );
        }
        return ret;
      }
    } catch (e) {
      ////print('Error getting daily absent report : $e');
    }
  }

  static getDailyReportAttendance(EmployeeDailyReportApiModal val) async {
    ////print("date in Attendance= ${val.date}");

    final String soapEnvelope = '''
    <soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
      <soap:Body>
        <DailyAttendance xmlns="http://tempuri.org/">
          <loginname>${val.loginName}</loginname>
          <username>${val.empCode}</username>
          <Date1>${val.date}</Date1>
        </DailyAttendance>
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
            'SOAPAction': 'http://tempuri.org/DailyAttendance',
          },
          validateStatus: (status) => true,
        ),
      );

      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('DailyAttendanceResponse').first;
        final innerXml = resultNode.innerText;
        final innerDocument = xml.XmlDocument.parse(innerXml);
        EmployeeDailyReportsModel? ret;
        for (var sharad in innerDocument.findAllElements("sharad")) {
          final empCode = sharad.findElements("EmpCode");
          final empName = sharad.findElements("EmployeeName");
          final status = sharad.findElements("Status");
          String? inTime = sharad.findElements("In1").first.text;
          String? outTime = sharad.findElements("Out1").first.text;
          String? hoursWorks = sharad.findElements("HoursWorks").first.text;
          final daysRemaining = sharad.findElements("Daysremaining");
          final phone = sharad.findElements("PhoneNo");
          ret = EmployeeDailyReportsModel(
              employeeCode: empCode.first.text,
              employeeName: empName.first.text,
              status: status.first.text,
              daysRemaining: daysRemaining.first.text,
              inTime: inTime,
              outTime: outTime,
              hoursWorks: hoursWorks,
              phoneNumber: phone.first.text);
        }
        return ret;
      }
    } catch (e) {
      ////print('Error getting daily report : $e');
    }
  }

  static Future<dynamic> getEmployeeGpsReport(
      EmployeeGpsReportApiModel val) async {
    final String soapEnvelope = '''
   <soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <GpsReport xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.empCode}</username>
      <Date1>${val.date}</Date1>
      <Empcode>${val.empCode}</Empcode>
    </GpsReport>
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
            'SOAPAction': 'http://tempuri.org/GpsReport',
          },
          validateStatus: (status) => true,
        ),
      );

      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document.findAllElements('GpsReportResponse').first;
        final innerXml = resultNode.innerText;

        final innerDocument = xml.XmlDocument.parse(innerXml);
        List<EmployeeGpsReportModel> ret = [];
        for (var sharad in innerDocument.findAllElements("sharad")) {
          final empCode = sharad.findElements("Cardno");
          final employeeName = sharad.findElements("empname");
          final location = sharad.findElements("Location");
          final time = sharad.findElements("Time");

          final obj = EmployeeGpsReportModel(
            empCode: empCode.first.text,
            employeeName: employeeName.first.text,
            location: location.first.text,
            time: time.first.text,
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

  static Future<List<EmployeeLeaveRecordModel>> getEmployeeLeaveRecord(
      EmployeeLeaveRecordApiModel val) async {
    final String soapEnvelope = '''
   <soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Leave_Balance_Employee xmlns="http://tempuri.org/">
      <loginname>${val.coorperateId}</loginname>
      <username>${val.employeeCode}</username>
      <Year>${val.year}</Year>
     </Leave_Balance_Employee>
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
            'SOAPAction': 'http://tempuri.org/Leave_Balance_Employee',
          },
          validateStatus: (status) => true,
        ),
      );

      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Leave_Balance_EmployeeResponse').first;
        final String innerXml = resultNode.innerText;

        if (innerXml.isEmpty) return [];

        final decoded = jsonDecode(innerXml);

        List<EmployeeLeaveRecordModel> ret = [];

        if (decoded is List) {
          for (var item in decoded) {
            ret.add(EmployeeLeaveRecordModel(
              total: item["Opening"],
              used: item["Consume"],
              balance: item["Balance"],
              leaveType: item["Leave"],
            ));
          }
        } else if (decoded is Map) {
          ret.add(EmployeeLeaveRecordModel(
            total: decoded["Opening"],
            used: decoded["Consume"],
            balance: decoded["Balance"],
            leaveType: decoded["Leave"],
          ));
        }

        return ret;
      } else {
        return [];
      }
    } catch (e) {
      print("Error getting leave record: $e");
      return [];
    }
  }

  static getMonthlyReport(EmployeeDailyReportApiModal val) async {
    // ////print("date in monthly report reeer= ${val.date}");

    ////print("date in monthly report reeer= ${val.date}");

    final String soapEnvelope = '''
  <soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <MonthlyAttendance xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.empCode}</username>
      <Date1>${val.date}</Date1>
    </MonthlyAttendance>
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
            'SOAPAction': 'http://tempuri.org/MonthlyAttendance',
          },
          validateStatus: (status) => true,
        ),
      );

      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('MonthlyAttendanceResponse').first;
        final innerXml = resultNode.innerText;
        final innerDocument = xml.XmlDocument.parse(innerXml);
        ////print(innerDocument);
        EmployeeMonthlyReportModel? ret;
        for (var sharad in innerDocument.findAllElements("sharad")) {
          final empCode = sharad.findElements("EmpCode").first.text;
          final employeeName = sharad.findElements("EmployeeName").first.text;
          final inTime = sharad.findElements("In1").first.text;
          final outTime = sharad.findElements("Out1").first.text;
          final status = sharad.findElements("Status").first.text;
          final hoursWorked = sharad.findElements("HoursWorks").first.text;

          ret = EmployeeMonthlyReportModel(
              employeeCode: empCode,
              employeeName: employeeName,
              inTime: inTime,
              outTime: outTime,
              status: status,
              hoursWorked: hoursWorked);
        }
        return ret;
      }
    } catch (e) {
      ////print('Error getting monthly report : $e');
    }
  }

  static getSalaryReport(EmployeeMonthlySalaryReportApiModel val) async {
    ////print("date in salary= ${val.date}");

    final String soapEnvelope = '''
 <soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <MonthlySalary xmlns="http://tempuri.org/">
      <loginname>${val.coorperateId}</loginname>
      <username>${val.empCode}</username>
      <Date1>${val.date}</Date1>
    </MonthlySalary>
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
            'SOAPAction': 'http://tempuri.org/MonthlySalary',
          },
          validateStatus: (status) => true,
        ),
      );
      // //log("salry report =${response.data}");

      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('MonthlySalaryResponse').first;
        final innerXml = resultNode.innerText;
        final innerDocument = xml.XmlDocument.parse(innerXml);
        EmployeeMonthlySalaryReportModel? ret;
        for (var sharad in innerDocument.findAllElements("sharad")) {
          final empCode = sharad.findElements("empcode").first.text;
          final employeeName = sharad.findElements("empname").first.text;
          final present = sharad.findElements("Present").first.text;
          final absent = sharad.findElements("Absent").first.text;
          final status = sharad.findElements("Status").first.text;
          final salary = sharad.findElements("HoursWorks").first.text;
          final statusList = status.split(" ");
          String wo = "";
          String hld = "";
          String leave = "";
          for (int i = 0; i < statusList.length; i++) {
            final status = statusList[i].split("-");
            if (status[0] == "WO") {
              wo = status[1];
            } else if (status[0] == "HLD") {
              hld = status[1];
            } else {
              leave = status[1];
            }
          }

          ret = EmployeeMonthlySalaryReportModel(
              employeeCode: empCode,
              employeeName: employeeName,
              present: present,
              absent: absent,
              wo: wo,
              hld: hld,
              leave: leave,
              salary: salary);
        }
        // ////print(ret!.hld);
        return ret;
      }
    } catch (e) {
      ////print('Error getting Gps report : $e');
    }
  }

  static Future<void> sendFirebaseToken(
    String firebaseToken,
  ) async {
    final String soapEnvelope = '''
     <soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <RegisterAdminforNotification xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
      <Mobileno>9813331901</Mobileno>
      <DeviceToken>$firebaseToken</DeviceToken>
      <type>1</type>
    </RegisterAdminforNotification>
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
            'SOAPAction': 'http://tempuri.org/RegisterAdminforNotification',
          },
        ),
      );
      response;
      // ////print('Firebase token sent successfully. Response: ${response.data}');
    } catch (e) {
      ////print('Error sending Firebase token: $e');
    }
  }

  static Future<String> getMatchesPhoto() async {
    final String soapEnvelope = '''
    <soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
      <soap:Body>
        <GetEmpPhoto xmlns="http://tempuri.org/">
          <loginname>${AppConstants.employeeLoginName}</loginname>
          <Empcode>${AppConstants.employeeCode}</Empcode>
        </GetEmpPhoto>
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
            'SOAPAction': 'http://tempuri.org/GetEmpPhoto',
          },
        ),
      );

      final document = xml.XmlDocument.parse(response.data);
      final base64ImageNode = document
          .findAllElements('GetEmpPhotoResult')
          .first
          .findElements('string')
          .first;

      final base64Image = base64ImageNode.text;
      ////print('Image data extracted successfully');
      return base64Image;
    } catch (e) {
      ////print('Error getting image: $e');
      throw Exception('Failed to load profile photo');
    }
  }

  static Future<dynamic> getProfilePhoto(String deviceToken) async {
    final String soapEnvelope = '''
  <soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
    <soap:Body>
      <GetEmpPhoto_User_New xmlns="http://tempuri.org/">
        <loginname>${AppConstants.employeeLoginName}</loginname>
        <Empcode>${AppConstants.employeeCode}</Empcode>
        <DeviceToken>$deviceToken</DeviceToken>
      </GetEmpPhoto_User_New>
    </soap:Body>
  </soap:Envelope>
  ''';

    print('token ${deviceToken}');

    try {
      Response response = await dio.post(
        '', // Add the actual URL here
        data: soapEnvelope,
        options: Options(
          sendTimeout: Duration(seconds: 10),
          receiveTimeout: Duration(seconds: 10),
          headers: {
            'Content-Type': 'text/xml; charset=utf-8',
            'SOAPAction': 'http://tempuri.org/GetEmpPhoto_User_New',
          },
        ),
      );
      // log(response.data);
      // Parse the XML response

      final document = xml.XmlDocument.parse(response.data);
      final resultNode =
          document.findAllElements('GetEmpPhoto_User_NewResult').first;

      final jsonString = resultNode.text;

      final jsonResponse = jsonDecode(jsonString);
      return jsonResponse;
    } on DioException catch (e) {
      // Specific Dio handling
      if (e.error is SocketException) {
        print('No internet connection');
      } else {
        print('Dio error: ${e.message}');
      }
      return null; // or a fallback
    } on SocketException {
      print('No internet connection');
      return null;
    } catch (e) {
      print('Unhandled error');
      return null;
    }
  }

  static Future<String> UploadBase64Photo(String photo) async {
    final String soapEnvelope = '''
  <soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <UpdateEmpPhoto_user xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
      <Photo>$photo</Photo>
    </UpdateEmpPhoto_user>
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
            'SOAPAction': 'http://tempuri.org/UpdateEmpPhoto_user',
          },
          validateStatus: (status) => true,
        ),
      );

      if (response.statusCode == 200) {
        final document = XmlDocument.parse(response.data);
        final result = document.findAllElements('string').first.text;
        // Check if the result contains the expected success message
        if (result
            .toLowerCase()
            .contains('profile photo update successfully')) {
          return 'Success';
        } else {
          return 'Failed';
        }
      } else {
        throw Exception('Error: ${response.statusCode} - ${response.data}');
      }
    } catch (e) {
      ////print('Error sending profile Image : $e');
      return 'Failed';
    }
  }

  static Future<List<dynamic>> leaveHistory(
      EmployeeLeaveHistoryApiModel val) async {
    final String soapEnvelope = '''
     <soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Leave_ApplicationList_Employee xmlns="http://tempuri.org/">
      <loginname>${val.coorperateId}</loginname>
      <username>${val.userName}</username>
      <fromdate>${val.fromDate}</fromdate>
       <todate>${val.toDate}</todate>
         <temp1></temp1>
     </Leave_ApplicationList_Employee>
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
            'SOAPAction': 'http://tempuri.org/Leave_ApplicationList_Employee',
          },
        ),
      );
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document
            .findAllElements('Leave_ApplicationList_EmployeeResult')
            .first;
        final innerXml = resultNode.innerText;
        final List<dynamic> res = jsonDecode(innerXml);
        ////print('   Leave history checking Response: ${res[0]}');
        return res;
      }
      return [];
    } catch (e) {
      ////print('Error sending leave history: $e');
      return [];
    }
  }
}

class MarkAttendanceResult {
  final bool success;
  final String address;
  final String? error;

  MarkAttendanceResult({
    required this.success,
    required this.address,
    this.error,
  });
}

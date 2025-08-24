import 'dart:async';
import 'dart:convert';
import 'package:biometrics/screen/admin/leave_screen/data/model/admin_leave_handel_api_model.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/employee_leave_modal.dart';
import 'package:xml/xml.dart' as xml;
import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/constants.dart';
import 'package:dio/dio.dart';

class AdminLeaveApi {
  static Future<dynamic> getAllLeave(String approveType) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Leave_ApplicationList xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
      <fromdate>${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}</fromdate>
      <todate>${DateTime.now().subtract(const Duration(days: 90)).year}-${DateTime.now().subtract(const Duration(days: 90)).month}-${DateTime.now().subtract(const Duration(days: 90)).day}</todate>
      <ApprovedType>$approveType</ApprovedType>
    </Leave_ApplicationList>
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
            'SOAPAction': 'http://tempuri.org/Leave_ApplicationList',
          },
          validateStatus: (status) => true,
        ),
      );

      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Leave_ApplicationListResult').first;
        final innerXml = resultNode.innerText;
        final List<dynamic> result = jsonDecode(innerXml);
        return result;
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

  static handleLeave(AdminLeaveHandelApiModel val) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <ApprovedLeave xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.employeeCode}</username>
      <leaveid>${val.id}</leaveid>
      <status>${val.status}</status>
    </ApprovedLeave>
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
            'SOAPAction': 'http://tempuri.org/ApprovedLeave',
          },
          validateStatus: (status) => true,
        ),
      );

      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('ApprovedLeaveResult').first;
        final innerXml = resultNode.innerText;

        return innerXml;
      }
      return "Error while getting leave. Server returned ${response.statusCode}";
    } catch (e) {
      String errorMsg;
      if (e is DioError) {
        errorMsg = "Network issue. Please check your internet connection.";
      } else if (e is TimeoutException) {
        errorMsg = "Request timed out. Please try again.";
      } else if (e is FormatException) {
        errorMsg = "Invalid server response. Please contact support.";
      } else {
        errorMsg = "Unexpected error occurred while handling leave.";
      }
      return errorMsg;
    }
  }

  static getAllEmployees() async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <EmployeeListwithdetails xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
    </EmployeeListwithdetails>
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
            'SOAPAction': 'http://tempuri.org/EmployeeListwithdetails',
          },
          validateStatus: (status) => true,
        ),
      );
      //print(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('EmployeeListwithdetailsResult').first;
        final innerXml = resultNode.innerText;
        final List<dynamic> result = jsonDecode(innerXml);
        // log('get all employee Sent Response: ${result}');
        return result;
      }
      return "Error while Getting Employees";
    } catch (e) {
      String errorMsg;
      if (e is DioError) {
        errorMsg = "Network issue. Please check your internet connection.";
      } else if (e is TimeoutException) {
        errorMsg = "Request timed out. Please try again.";
      } else if (e is FormatException) {
        errorMsg = "Invalid server response. Please contact support.";
      } else {
        errorMsg = "Unexpected error occurred while inserting employee.";
      }
      return errorMsg;
    }
  }

  static getLeaveCode() async {
    String soapEnvelope = '''
    <soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <GetleaveCode xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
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
      //print(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document.findAllElements('GetleaveCodeResult').first;
        final innerXml = resultNode.children;
        List<dynamic>? result = [];
        for (int i = 1; i < innerXml.length; i++) {
          result.add(innerXml[i].text);
        }
        // final List<dynamic> result = jsonDecode(innerXml);
        // log('get all employee Sent Response: ${result}');
        return result;
      }
      return "error ehile getting data";
    } catch (e) {
      String errorMsg;
      if (e is DioError) {
        errorMsg = "Network issue. Please check your internet connection.";
      } else if (e is TimeoutException) {
        errorMsg = "Request timed out. Please try again.";
      } else if (e is FormatException) {
        errorMsg = "Invalid server response. Please contact support.";
      } else {
        errorMsg = "Unexpected error occurred while inserting employee.";
      }
      return errorMsg;
    }
  }

  static applyLeaveEmployee(EmployeeLeaveModal val) async {
    final String soapEnvelope = '''
     <soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
       <soap:Body>
         <LeaveApplyforEmployee_New xmlns="http://tempuri.org/">
           <loginname>${val.loginName}</loginname>
           <username>${val.username}</username>
           <leavecode>${val.leaveCode}</leavecode>
           <days>${val.leaveDuration}</days>
           <fromdate>${val.fromDate}</fromdate>
           <todate>${val.toDate}</todate>
           <reason>${val.reason}</reason>
         </LeaveApplyforEmployee_New>
       </soap:Body>
      </soap:Envelope>
  ''';

    print(soapEnvelope);

    try {
      Response response = await dio.post(
        '',
        data: soapEnvelope,
        options: Options(
          headers: {
            'Content-Type': 'text/xml; charset=utf-8',
            'SOAPAction': 'http://tempuri.org/LeaveApplyforEmployee_New',
          },
          validateStatus: (status) => true,
        ),
      );

      print(response);

      final document = xml.XmlDocument.parse(response.data);
      final resultNode =
          document.findAllElements('LeaveApplyforEmployee_NewResult').first;
      final innerXml = resultNode.innerText;

      return innerXml.contains("Successfully") ? true : innerXml;
    } catch (e) {
      String errorMsg;
      if (e is DioError) {
        errorMsg = "Network issue. Please check your internet connection.";
      } else if (e is TimeoutException) {
        errorMsg = "Request timed out. Please try again.";
      } else if (e is FormatException) {
        errorMsg = "Invalid server response. Please contact support.";
      } else {
        errorMsg = "Unexpected error occurred while applying leave.";
      }
      return errorMsg;
    }
  }
}

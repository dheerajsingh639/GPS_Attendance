import 'dart:async';
import 'dart:convert';

import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/Manual_punch/data/model/admin_manual_punch_insert_model.dart';
import 'package:dio/dio.dart';
import 'package:biometrics/global/base_url.dart';
import 'package:xml/xml.dart' as xml;

class AdminManualPunchApi {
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
      // ////print(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('EmployeeListwithdetailsResult').first;
        final innerXml = resultNode.innerText;
        final List<dynamic> result = jsonDecode(innerXml);
        //log('get all employee Sent Response: ${result}');
        return result;
      }
      return "Error while getting data";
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

  static manualPunchEmployee(AdminManualPunchInsertModel val) async {
    ////print(val.id);
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <MarkManualAttendance xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.employeeCode}</username>
      <Empid>${val.id}</Empid>
      <punchdate>${val.date}</punchdate>
      <intime>${val.inTime}</intime>
      <OutTime>${val.outTime}</OutTime>
    </MarkManualAttendance>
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
            'SOAPAction': 'http://tempuri.org/MarkManualAttendance',
          },
          validateStatus: (status) => true,
        ),
      );
      ////print(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('MarkManualAttendanceResponse').first;
        final innerXml = resultNode.innerText;
        //log('get all employee Sent Response: ${innerXml}');
        return innerXml.contains("Successfully") ? true : innerXml;
      }
      return "Error While Inserting Manual Punch";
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
}

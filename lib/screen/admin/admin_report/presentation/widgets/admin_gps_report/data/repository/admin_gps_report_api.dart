import 'dart:async';
import 'dart:convert';

import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_report/data/model/admin_gps_report_api_modal.dart';
// import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_report/data/model/admin_gps_report_modal.dart';
import 'package:dio/dio.dart';
import 'package:biometrics/global/base_url.dart';
import 'package:xml/xml.dart' as xml;

class AdminGpsReportApi {
  static getEmployee() async {
    final soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <EmployeeList xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
    </EmployeeList>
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
            'SOAPAction': 'http://tempuri.org/EmployeeList',
          },
          validateStatus: (status) => true,
        ),
      );
      // ////print(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document.findAllElements('EmployeeListResult').first;
        final innerXml = resultNode.innerText;
        final result = jsonDecode(innerXml);
        // ////print(result.runtimeType);
        return result;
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
        errorMsg = "Unexpected error occurred while inserting employee.";
      }
      return errorMsg;
    }
  }

  static getGpsReport(AdminGpsReportApiModal val) async {
    // ////print(val.date);
    // ////print(val.coorperateId);
    // ////print(val.userName);
    // ////print(val.empCode);
    // <Empcode>${val.empCode}</Empcode>
    final soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <GPS_PUnch_Report xmlns="http://tempuri.org/">
      <loginname>${val.coorperateId}</loginname>
      <username>${val.userName}</username>
      <Entrydate>${val.date}</Entrydate>
    </GPS_PUnch_Report>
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
            'SOAPAction': 'http://tempuri.org/GPS_PUnch_Report',
          },
          validateStatus: (status) => true,
        ),
      );
      // ////print(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('GPS_PUnch_ReportResult').first;
        final innerXml = resultNode.innerText;

        return jsonDecode(innerXml);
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
        errorMsg = "Unexpected error occurred while inserting employee.";
      }
      return errorMsg;
    }
  }

  static getRoute(AdminGpsReportApiModal val) async {
    final soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <View_Employee_Route_Map xmlns="http://tempuri.org/">
      <loginname>${val.coorperateId}</loginname>
      <Empcode>${val.empCode}</Empcode>
      <Entrydate>${val.date}</Entrydate>
    </View_Employee_Route_Map>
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
            'SOAPAction': 'http://tempuri.org/View_Employee_Route_Map',
          },
          validateStatus: (status) => true,
        ),
      );
      // log("${dio.options.baseUrl}-${response.data}");
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('View_Employee_Route_MapResult').first;
        final innerXml = resultNode.innerText;

        // log("employee coordinates = $innerXml");
        return jsonDecode(innerXml);
      }
      return "error while getting coordinates";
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

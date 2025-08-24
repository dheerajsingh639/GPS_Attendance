import 'dart:async';
import 'dart:convert';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_punch/data/model/admin_gps_punch_modal.dart';
import 'package:dio/dio.dart';
import 'package:biometrics/global/base_url.dart';
import 'package:xml/xml.dart' as xml;

class AdminGpsPunchApi {

  static getAllGpsPunch(AdminGpsPunchModal val) async {
    final soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Gps_Punchlist xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.employeeCode}</username>
      <Entrydate>${val.entryDate}</Entrydate>
    </Gps_Punchlist>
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
            'SOAPAction': 'http://tempuri.org/Gps_Punchlist',
          },
          validateStatus: (status) => true,
        ),
      );

      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document.findAllElements('Gps_PunchlistResult').first;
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
      } else {
        errorMsg = "Unexpected error occurred: $e";
      }
      return errorMsg;
    }
  }

  static handleGpsPunch(AdminGpsPunchModal val) async {
    final soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Approved_Gps xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.employeeCode}</username>
      <punchid>${val.punchId}</punchid>
      <status>${val.status}</status>
    </Approved_Gps>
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
            'SOAPAction': 'http://tempuri.org/Approved_Gps',
          },
          validateStatus: (status) => true,
        ),
      );
      //log(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document.findAllElements('Approved_GpsResult').first;
        final innerXml = resultNode.innerText;
        // final List<dynamic> result = jsonDecode(innerXml);
        //log("Approve punch list $innerXml");
        // List<AdminGpsReportModal> ret = [];

        // ////print(ret[0].employeeName);
        // return ret;
        return innerXml.contains("Approved") || innerXml.contains("Deleted")
            ? true
            : innerXml;
      }
      return "Error While approving Data";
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

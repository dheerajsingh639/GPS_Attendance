import 'dart:async';
import 'dart:convert';

import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/gps_tracker/data/model/admin_gps_tracker_update_model.dart';
import 'package:dio/dio.dart';
import 'package:xml/xml.dart' as xml;

class AdminGpsTrackerApi {
  static getGpsTrackerList() async {
    // ////print(val.date);
    // ////print(val.coorperateId);
    // ////print(val.userName);
    final soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <ActiveGpsList xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
    </ActiveGpsList>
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
            'SOAPAction': 'http://tempuri.org/ActiveGpsList',
          },
          validateStatus: (status) => true,
        ),
      );
      ////print(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('ActiveGpsListResult').first;
        final innerXml = resultNode.innerText;

        ////print("gps=${jsonDecode(innerXml).runtimeType}");

        // ////print(ret!.employeeName);
        return jsonDecode(innerXml);
      }
      return "Error while getting User Gps List";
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

  static updateGpsTrackerList(AdminGpsTrackerUpdateModel val) async {
    // print(val.status);
    final soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
     <UpdateActiveGps xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.userName}</username>
      <empcode>${val.empcode}</empcode>
      <status>${val.status}</status>
      <minuts>${val.minutes}</minuts>
    </UpdateActiveGps>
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
            'SOAPAction': 'http://tempuri.org/UpdateActiveGps',
          },
          validateStatus: (status) => true,
        ),
      );
      ////print(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('UpdateActiveGpsResult').first;
        final innerXml = resultNode.innerText;

        ////print("update gps=${innerXml}");

        // ////print(ret!.employeeName);
        return (innerXml.contains("Update ") ? true : innerXml);
      }
      return "Error while getting User Gps List";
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

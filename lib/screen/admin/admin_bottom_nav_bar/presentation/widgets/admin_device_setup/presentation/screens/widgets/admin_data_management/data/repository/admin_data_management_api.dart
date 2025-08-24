import 'dart:async';
import 'dart:convert';

import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_data_management/data/model/admin_data_management_model.dart';
import 'package:dio/dio.dart';
import 'package:biometrics/global/base_url.dart';
import 'package:xml/xml.dart' as xml;

class AdminDataManagementApi {

  static Future<dynamic> connectDevice(AdminDataManagementModel val) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Connect_Device xmlns="http://tempuri.org/">
      <DeviceModelNo>${val.deviceModelNo}</DeviceModelNo>
      <SerialNumber>${val.serialNo}</SerialNumber>
    </Connect_Device>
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
            'SOAPAction': 'http://tempuri.org/Connect_Device',
          },
          validateStatus: (status) => true,
        ),
      );

      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document.findAllElements('Connect_DeviceResult').first;
        final innerXml = resultNode.innerText;

        return innerXml;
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

  static openGate(AdminDataManagementModel val) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Open_Gate xmlns="http://tempuri.org/">
      <DeviceModelNo>${val.deviceModelNo}</DeviceModelNo>
      <SerialNumber>${val.serialNo}</SerialNumber>
      <Status>${val.status}</Status>
    </Open_Gate>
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
            'SOAPAction': 'http://tempuri.org/Open_Gate',
          },
          validateStatus: (status) => true,
        ),
      );
      // ////print("thano preshnam? ${response.data}");
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document.findAllElements('Open_GateResult').first;
        final innerXml = resultNode.innerText;
        // final List<dynamic> result = jsonDecode(innerXml);
        //log('open gate Sent Response: ${innerXml}');
        return innerXml.contains("Open") ? true : innerXml;
      }
      return "Error while Open Gate";
    } catch (e) {
      ////print("error in open gate= $e");
      return e.toString();
    }
  }

  static downloadData(AdminDataManagementModel val) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Download_Attendance_Log xmlns="http://tempuri.org/">
      <DeviceModelNo>${val.deviceModelNo}</DeviceModelNo>
      <SerialNumber>${val.serialNo}</SerialNumber>
      <FromDate>${val.fromDate}</FromDate>
      <ToDate>${val.toDate}</ToDate>
    </Download_Attendance_Log>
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
            'SOAPAction': 'http://tempuri.org/Download_Attendance_Log',
          },
          validateStatus: (status) => true,
        ),
      );
      ////print("thano preshnam? ${response.data}");
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Download_Attendance_LogResult').first;
        final innerXml = resultNode.innerText;
        //log('download data Sent Response: $innerXml');
        return innerXml == "1" ? true : innerXml;
      }
      return "Error while download data";
    } catch (e) {
      ////print("error in download data= $e");
      return e.toString();
    }
  }

  static viewAttendanceData(AdminDataManagementModel val) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <view_Attendance_Log xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <UserName>${val.userName}</UserName>
      <SerialNumber>${val.serialNo}</SerialNumber>
      <FromDate>${val.fromDate}</FromDate>
      <ToDate>${val.toDate}</ToDate>
    </view_Attendance_Log>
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
            'SOAPAction': 'http://tempuri.org/view_Attendance_Log',
          },
          validateStatus: (status) => true,
        ),
      );
      ////print("view data result= ${response.data}");
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('view_Attendance_LogResult').first;
        final innerXml = resultNode.innerText;
        //log('view attendance Sent Response: $innerXml');
        try {
          final List<dynamic> result = jsonDecode(innerXml);
          return result;
        } catch (e) {
          return innerXml;
        }
      }
      return "Error while view attendance";
    } catch (e) {
      ////print("error in view attendance= $e");
      return e.toString();
    }
  }

  static Future<dynamic> processData(AdminDataManagementModel val) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Attendance_Process xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <UserName>${val.userName}</UserName>
      <FromDate>${val.fromDate}</FromDate>
      <ToDate>${val.toDate}</ToDate>
    </Attendance_Process>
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
            'SOAPAction': 'http://tempuri.org/Attendance_Process',
          },
          validateStatus: (status) => true,
        ),
      );

      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Attendance_ProcessResult').first;
        final innerXml = resultNode.innerText;

        // If server responds with "complete", return true
        return innerXml.contains("complete") ? true : innerXml;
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

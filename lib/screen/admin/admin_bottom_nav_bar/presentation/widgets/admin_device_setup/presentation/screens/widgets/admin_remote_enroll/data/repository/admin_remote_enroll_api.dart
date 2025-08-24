import 'dart:async';
import 'dart:convert';
import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_remote_enroll/data/model/admin_remote_enroll_model.dart';
import 'package:dio/dio.dart';
import 'package:xml/xml.dart' as xml;

class AdminRemoteEnrollApi {
  static getAllDevice() async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <getDeviceList xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
    </getDeviceList>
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
            'SOAPAction': 'http://tempuri.org/getDeviceList',
          },
          validateStatus: (status) => true,
        ),
      );
      // ////print("thano preshnam? ${response.data}");
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('getDeviceListResult').first;
        final innerXml = resultNode.innerText;
        final List<dynamic> result = jsonDecode(innerXml);
        //log('get all Device Sent Response: ${result}');
        return result;
      }
      return "Error while Getting device";
    } catch (e) {
      ////print("error in getting all device= $e");
      return e.toString();
    }
  }

  static connectDevice(AdminRemoteEnrollModel val) async {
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
        final resultNode =
            document.findAllElements('Connect_DeviceResult').first;
        final innerXml = resultNode.innerText;
        return innerXml;
      }
      return "Error while connecting device. Server returned ${response.statusCode}";
    } catch (e) {
      String errorMsg;
      if (e is DioError) {
        errorMsg = "Network issue. Please check your internet connection.";
      } else if (e is TimeoutException) {
        errorMsg = "Request timed out. Please try again.";
      } else if (e is FormatException) {
        errorMsg = "Invalid server response. Please contact support.";
      } else {
        errorMsg = "Unexpected error occurred while connecting device.";
      }
      return errorMsg;
    }
  }

  static remoteConnect(AdminRemoteEnrollModel val) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Remote_Enroll_Command xmlns="http://tempuri.org/">
      <DeviceModelNo>${val.deviceModelNo}</DeviceModelNo>
      <SerialNumber>${val.serialNo}</SerialNumber>
      <EnrollNumber>${val.enrollNumber}</EnrollNumber>
      <EmployeeName>${val.employeeName}</EmployeeName>
      <user_privilege>${val.userPrivilege}</user_privilege>
      <backup_number>${val.backupNo}</backup_number>
    </Remote_Enroll_Command>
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
            'SOAPAction': 'http://tempuri.org/Remote_Enroll_Command',
          },
          validateStatus: (status) => true,
        ),
      );

      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Remote_Enroll_CommandResult').first;
        final innerXml = resultNode.innerText;
        return innerXml.contains("Complete") ? true : innerXml;
      }
      return "Error while remote connecting. Server returned ${response.statusCode}";
    } catch (e) {
      String errorMsg;
      if (e is DioError) {
        errorMsg = "Network issue. Please check your internet connection.";
      } else if (e is TimeoutException) {
        errorMsg = "Request timed out. Please try again.";
      } else if (e is FormatException) {
        errorMsg = "Invalid server response. Please contact support.";
      } else {
        errorMsg = "Unexpected error occurred while remote connecting device.";
      }
      return errorMsg;
    }
  }
}

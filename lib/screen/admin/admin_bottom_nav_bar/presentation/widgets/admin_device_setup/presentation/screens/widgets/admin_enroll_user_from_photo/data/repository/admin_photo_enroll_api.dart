import 'dart:convert';
import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_enroll_user_from_photo/data/model/admin_photo_enroll_model.dart';
import 'package:dio/dio.dart';
import 'package:xml/xml.dart' as xml;

class AdminPhotoEnrollApi {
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

  static connectDevice(AdminPhotoEnrollModel val) async {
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
      // ////print("thano preshnam? ${response.data}");
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Connect_DeviceResult').first;
        final innerXml = resultNode.innerText;
        // final List<dynamic> result = jsonDecode(innerXml);
        //log('get all Device Sent Response: ${innerXml}');
        return innerXml;
      }
      return "Error while Connecting device";
    } catch (e) {
      ////print("error in Connecting all device= $e");
      return e.toString();
    }
  }

  static enrollPhotoInDevice(AdminPhotoEnrollModel val) async {
    // ////print(val.deviceModelNo);
    // ////print(val.serialNo);
    // //log(val.imageInBase64.toString());
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Enroll_Photo_InDevice xmlns="http://tempuri.org/">
      <DeviceModelNo>${val.deviceModelNo}</DeviceModelNo>
      <SerialNumber>${val.serialNo}</SerialNumber>
      <EnrollNumber>${val.enrollNumber}</EnrollNumber>
      <EmployeeName>${val.employeeName}</EmployeeName>
      <user_privilege>${val.userPrivilege}</user_privilege>
      <ImageBase64>${val.imageInBase64}</ImageBase64>
    </Enroll_Photo_InDevice>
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
            'SOAPAction': 'http://tempuri.org/Enroll_Photo_InDevice',
          },
          validateStatus: (status) => true,
        ),
      );
      // ////print("thano preshnam? ${response.data}");
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Enroll_Photo_InDeviceResult').first;
        final innerXml = resultNode.innerText;
        // final List<dynamic> result = jsonDecode(innerXml);
        //log('connect device Sent Response: ${innerXml}');
        return innerXml.contains("complete") ? true : innerXml;
      }
      return "Error while Remote Connecting ";
    } catch (e) {
      ////print("error in Remote Connecting = $e");
      return e.toString();
    }
  }
}

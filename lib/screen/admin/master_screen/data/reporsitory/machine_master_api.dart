import 'dart:async';
import 'dart:convert';
import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/machine_master/machine_master_add_device_model.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/machine_master/machine_master_delete_model.dart';
import 'package:dio/dio.dart';
import 'package:xml/xml.dart' as xml;

class MachineMasterApi {
  static Future<dynamic> getAllDevice() async {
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
      final response = await dio.post(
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

      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document.findAllElements('getDeviceListResult').first;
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

  static getAllBranch() async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Bind_Branch_List xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
    </Bind_Branch_List>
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
            'SOAPAction': 'http://tempuri.org/Bind_Branch_List',
          },
          validateStatus: (status) => true,
        ),
      );
      // log(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Bind_Branch_ListResult').first;
        final innerXml = resultNode.innerText;
        final List<dynamic> result = jsonDecode(innerXml);
        // //print('get all Branch for emp Sent Response: ${result}');
        return result;
      }
      return 'Error While getting Branch';
    }catch (e) {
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

  static getAllModel() async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <getDevice_ModelList xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
    </getDevice_ModelList>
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
            'SOAPAction': 'http://tempuri.org/getDevice_ModelList',
          },
          validateStatus: (status) => true,
        ),
      );
      // log(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('getDevice_ModelListResult').first;
        final innerXml = resultNode.innerText;
        final List<dynamic> result = jsonDecode(innerXml);
        // //print('get all device model for emp Sent Response: ${result}');
        return result;
      }
      return 'Error While getting Device Model';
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

  static getDevicePort(String modelNo) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Get_ServerIp_ServerPort_BYModelNo xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
      <DeviceModelNo>$modelNo</DeviceModelNo>
    </Get_ServerIp_ServerPort_BYModelNo>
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
            'SOAPAction':
                'http://tempuri.org/Get_ServerIp_ServerPort_BYModelNo',
          },
          validateStatus: (status) => true,
        ),
      );
      // log(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document
            .findAllElements('Get_ServerIp_ServerPort_BYModelNoResult')
            .first;
        final innerXml = resultNode.innerText;
        final result = jsonDecode(innerXml);
        //print('get device model port  Sent Response: ${result}');
        return result;
      }
      return 'Error While getting Device Model port';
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

  static addDevice(MachineMasterAddDeviceModel val) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <AddDevice xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.employeeCode}</username>
      <Deviceno>${val.machineNo}</Deviceno>
      <Device_SerialNo>${val.deviceSerialNo}</Device_SerialNo>
      <Device_In_Out_Mode>${val.mode}</Device_In_Out_Mode>
      <Device_Model>${val.deviceModel}</Device_Model>
      <Branchid>${val.branch}</Branchid>
      <Device_Name>${val.deviceName}</Device_Name>
      <Srno_for_synchronizationEnrollment>${val.srnoForsynchronizationEnrollment}</Srno_for_synchronizationEnrollment>
      <DevicePort>${val.devicePort}</DevicePort>
      <TimeZone>${val.timeZone}</TimeZone>
    </AddDevice>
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
            'SOAPAction': 'http://tempuri.org/AddDevice',
          },
          validateStatus: (status) => true,
        ),
      );
      // log(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document.findAllElements('AddDeviceResult').first;
        final innerXml = resultNode.innerText;
        // final List<dynamic> result = jsonDecode(innerXml);
        //print('Add device Sent Response: ${innerXml}');
        return innerXml.contains("Successfully") ? true : innerXml;
      }
      return 'Error While getting Branch';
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

  static updateDevice(MachineMasterAddDeviceModel val) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <UpdateDevice xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.employeeCode}</username>
      <MachineId>${val.id}</MachineId>
      <Deviceno>${val.machineNo}</Deviceno>
      <Device_In_Out_Mode>${val.mode}</Device_In_Out_Mode>
      <Device_Model>${val.deviceModel}</Device_Model>
      <Branchid>${val.branch}</Branchid>
      <Device_Name>${val.deviceName}</Device_Name>
      <Srno_for_synchronizationEnrollment>${val.srnoForsynchronizationEnrollment}</Srno_for_synchronizationEnrollment>
      <DevicePort>${val.devicePort}</DevicePort>
      <TimeZone>${val.timeZone}</TimeZone>
    </UpdateDevice>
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
            'SOAPAction': 'http://tempuri.org/UpdateDevice',
          },
          validateStatus: (status) => true,
        ),
      );
      // log(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document.findAllElements('UpdateDeviceResult').first;
        final innerXml = resultNode.innerText;
        // final List<dynamic> result = jsonDecode(innerXml);
        //print('update device Sent Response: ${innerXml}');
        return innerXml.contains("Successfully") ? true : innerXml;
      }
      return 'Error While updating Branch';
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

  static deleteDevice(MachineMasterDeleteModel val) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <DeleteDevice xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.employeeCode}</username>
      <MachineId>${val.id}</MachineId>
      <DeviceSrno>${val.deviceSrno}</DeviceSrno>
    </DeleteDevice>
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
            'SOAPAction': 'http://tempuri.org/DeleteDevice',
          },
          validateStatus: (status) => true,
        ),
      );
      // log(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document.findAllElements('DeleteDeviceResult').first;
        final innerXml = resultNode.innerText;
        // final List<dynamic> result = jsonDecode(innerXml);
        //print('delete device Sent Response: ${innerXml}');
        return innerXml.contains("Successfully") ? true : innerXml;
      }
      return 'Error While getting Branch';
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

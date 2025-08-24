import 'dart:async';
import 'dart:convert';
import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_device_control/data/model/admin_device_control_model.dart';
import 'package:dio/dio.dart';
import 'package:xml/xml.dart' as xml;

class AdminDeviceControlApi {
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

  static getAllUser(AdminDeviceControlModel val) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Download_Device_User_List xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <UserName>${val.userName}</UserName>
      <DeviceModelNo>${val.deviceModelNo}</DeviceModelNo>
      <SerialNumber>${val.serialNo}</SerialNumber>
    </Download_Device_User_List>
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
            'SOAPAction': 'http://tempuri.org/Download_Device_User_List',
          },
          validateStatus: (status) => true,
        ),
      );
      // ////print("thano preshnam? ${response.data}");
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Download_Device_User_ListResult').first;
        final innerXml = resultNode.innerText;
        final List<dynamic> result = jsonDecode(innerXml);
        //log('get all user Sent Response: ${result}');
        return result;
      }
      return "Error while Getting user";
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

  static loadFromDB(AdminDeviceControlModel val) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Load_Enroll_Data_from_Database xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <UserName>${val.userName}</UserName>
      <DeviceModelNo>${val.deviceModelNo}</DeviceModelNo>
    </Load_Enroll_Data_from_Database>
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
            'SOAPAction': 'http://tempuri.org/Load_Enroll_Data_from_Database',
          },
          validateStatus: (status) => true,
        ),
      );
      // ////print("thano preshnam? ${response.data}");
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document
            .findAllElements('Load_Enroll_Data_from_DatabaseResult')
            .first;
        final innerXml = resultNode.innerText;
        final List<dynamic> result = jsonDecode(innerXml);
        //log('Load db Sent Response: $result');
        return result;
      }
      return "Error while loading db";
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

  static downloadDb(AdminDeviceControlModel val) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Download_Device_EnrollData xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <UserName>${val.userName}</UserName>
      <DeviceModelNo>${val.deviceModelNo}</DeviceModelNo>
      <SerialNumber>${val.serialNo}</SerialNumber>
      <USerID>${val.userId}</USerID>
    </Download_Device_EnrollData>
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
            'SOAPAction': 'http://tempuri.org/Download_Device_EnrollData',
          },
          validateStatus: (status) => true,
        ),
      );
      // ////print("thano preshnam? ${response.data}");
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Download_Device_EnrollDataResult').first;
        final innerXml = resultNode.innerText;

        //log('downLoad db Sent Response: $innerXml');
        return innerXml.contains("Complete") ? true : innerXml;
      }
      return "Error while  downloading db";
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

  static deleteFromDb(AdminDeviceControlModel val) async {
    ////print(val.deviceModelNo);
    ////print(val.userId);
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Delete_Enroll_Data_from_Database xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <UserName>${val.userName}</UserName>
      <DeviceModelNo>${val.deviceModelNo}</DeviceModelNo>
      <USerID>${val.userId}</USerID>
    </Delete_Enroll_Data_from_Database>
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
            'SOAPAction': 'http://tempuri.org/Delete_Enroll_Data_from_Database',
          },
          validateStatus: (status) => true,
        ),
      );
      ////print("thano preshnam? ${response.data}");
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document
            .findAllElements('Delete_Enroll_Data_from_DatabaseResult')
            .first;
        final innerXml = resultNode.innerText;

        //log('delete from db Sent Response: $innerXml');
        return innerXml.contains("Deleted") ? true : innerXml;
      }
      return "Error while  deleting db";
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

  static uploadSelectedUsers(AdminDeviceControlModel val) async {
    ////print(val.deviceModelNo);
    ////print(val.userId);
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Upload_Device_EnrollData xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <UserName>${val.userName}</UserName>
      <DeviceModelNo>${val.deviceModelNo}</DeviceModelNo>
      <SerialNumber>${val.serialNo}</SerialNumber>
      <USerID>${val.userId}</USerID>
    </Upload_Device_EnrollData>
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
            'SOAPAction': 'http://tempuri.org/Upload_Device_EnrollData',
          },
          validateStatus: (status) => true,
        ),
      );
      ////print("thano preshnam? ${response.data}");
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Upload_Device_EnrollDataResult').first;
        final innerXml = resultNode.innerText;

        //log('Upload Selected Users from db Sent Response: $innerXml');
        return innerXml.contains("Complete") ? true : innerXml;
      }
      return "Error while  uploading Selected Users";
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

  static uploadName(AdminDeviceControlModel val) async {
    ////print(val.deviceModelNo);
    ////print(val.userId);
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Upload_Device_Name xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <UserName>${val.userName}</UserName>
      <DeviceModelNo>${val.deviceModelNo}</DeviceModelNo>
      <SerialNumber>${val.serialNo}</SerialNumber>
      <USerID>${val.userId}</USerID>
    </Upload_Device_Name>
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
            'SOAPAction': 'http://tempuri.org/Upload_Device_Name',
          },
          validateStatus: (status) => true,
        ),
      );
      ////print("thano preshnam? ${response.data}");
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Upload_Device_NameResult').first;
        final innerXml = resultNode.innerText;

        //log('Upload Name from db Sent Response: $innerXml');
        return innerXml.contains("Complete") ? true : innerXml;
      }
      return "Error while  uploading name";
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

  static deleteUser(AdminDeviceControlModel val) async {
    ////print(val.deviceModelNo);
    ////print(val.userId);
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Delete_Device_EnrollData xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <UserName>${val.userName}</UserName>
      <DeviceModelNo>${val.deviceModelNo}</DeviceModelNo>
      <SerialNumber>${val.serialNo}</SerialNumber>
      <USerID>${val.userId}</USerID>
    </Delete_Device_EnrollData>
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
            'SOAPAction': 'http://tempuri.org/Delete_Device_EnrollData',
          },
          validateStatus: (status) => true,
        ),
      );
      ////print("thano preshnam? ${response.data}");
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Delete_Device_EnrollDataResult').first;
        final innerXml = resultNode.innerText;

        //log('Delete user from db Sent Response: $innerXml');
        return innerXml.contains("Deleted") ? true : innerXml;
      }
      return "Error while  Deleting User";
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

  static deleteAllUser(AdminDeviceControlModel val) async {
    ////print(val.deviceModelNo);
    ////print(val.userId);
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Delete_Device_ALl_User xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <UserName>${val.userName}</UserName>
      <DeviceModelNo>${val.deviceModelNo}</DeviceModelNo>
      <SerialNumber>${val.serialNo}</SerialNumber>
    </Delete_Device_ALl_User>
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
            'SOAPAction': 'http://tempuri.org/Delete_Device_ALl_User',
          },
          validateStatus: (status) => true,
        ),
      );
      ////print("thano preshnam? ${response.data}");
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Delete_Device_ALl_UserResult').first;
        final innerXml = resultNode.innerText;

        //log('Delete All user Sent Response: $innerXml');
        return innerXml.contains("Deleted") ? true : innerXml;
      }
      return "Error while  Deleting All User";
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

  static clearLog(AdminDeviceControlModel val) async {
    ////print(val.deviceModelNo);
    ////print(val.userId);
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Device_ALL_Log xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <UserName>${val.userName}</UserName>
      <DeviceModelNo>${val.deviceModelNo}</DeviceModelNo>
      <SerialNumber>${val.serialNo}</SerialNumber>
    </Device_ALL_Log>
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
            'SOAPAction': 'http://tempuri.org/Device_ALL_Log',
          },
          validateStatus: (status) => true,
        ),
      );
      ////print("thano preshnam? ${response.data}");
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Device_ALL_LogResult').first;
        final innerXml = resultNode.innerText;

        //log('Clear log Sent Response: $innerXml');
        return innerXml.contains("Clear") ? true : innerXml;
      }
      return "Error while  Clear Log";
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

  static removeAdmin(AdminDeviceControlModel val) async {
    ////print(val.deviceModelNo);
    ////print(val.userId);
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Device_RemoteAdmin xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <UserName>${val.userName}</UserName>
      <DeviceModelNo>${val.deviceModelNo}</DeviceModelNo>
      <SerialNumber>${val.serialNo}</SerialNumber>
      <USerID>${val.userId}</USerID>
    </Device_RemoteAdmin>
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
            'SOAPAction': 'http://tempuri.org/Device_RemoteAdmin',
          },
          validateStatus: (status) => true,
        ),
      );
      ////print("thano preshnam? ${response.data}");
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Device_RemoteAdminResult').first;
        final innerXml = resultNode.innerText;

        //log('remove Admin Sent Response: $innerXml');
        return innerXml.contains("Remove") ? true : innerXml;
      }
      return "Error while  remove Admin";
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

  static setAdmin(AdminDeviceControlModel val) async {
    ////print(val.deviceModelNo);
    ////print(val.userId);
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Device_RemoteSetAdmin xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <UserName>${val.userName}</UserName>
      <DeviceModelNo>${val.deviceModelNo}</DeviceModelNo>
      <SerialNumber>${val.serialNo}</SerialNumber>
      <USerID>${val.userId}</USerID>
    </Device_RemoteSetAdmin>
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
            'SOAPAction': 'http://tempuri.org/Device_RemoteSetAdmin',
          },
          validateStatus: (status) => true,
        ),
      );
      ////print("thano preshnam? ${response.data}");
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Device_RemoteSetAdminResult').first;
        final innerXml = resultNode.innerText;

        //log('Set Admin Sent Response: $innerXml');
        return innerXml.contains("Set") ? true : innerXml;
      }
      return "Error while Set Admin";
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

  static openDoor(AdminDeviceControlModel val) async {
    ////print(val.deviceModelNo);
    ////print(val.userId);
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Device_Settime xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <UserName>${val.userName}</UserName>
      <DeviceModelNo>${val.deviceModelNo}</DeviceModelNo>
      <SerialNumber>${val.serialNo}</SerialNumber>
    </Device_Settime>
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
            'SOAPAction': 'http://tempuri.org/Device_Settime',
          },
          validateStatus: (status) => true,
        ),
      );
      ////print("thano preshnam? ${response.data}");
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Device_SettimeResult').first;
        final innerXml = resultNode.innerText;

        //log(' open Door Sent Response: $innerXml');
        return innerXml.contains("done") ? true : innerXml;
      }
      return "Error while open Door";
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

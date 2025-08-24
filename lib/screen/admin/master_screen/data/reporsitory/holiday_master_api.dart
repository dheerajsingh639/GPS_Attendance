import 'dart:async';

import 'package:biometrics/screen/admin/master_screen/data/model/holiday_master/holiday_master_api_modal.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/holiday_master/holiday_master_delete_api_modal.dart';
import 'package:dio/dio.dart';
import 'package:xml/xml.dart' as xml;
import 'dart:convert';
import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/constants.dart';

class HolidayMasterApi {
  static getAllHoliday() async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <HolidayList xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
    </HolidayList>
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
            'SOAPAction': 'http://tempuri.org/HolidayList',
          },
          validateStatus: (status) => true,
        ),
      );
      // log(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document.findAllElements('HolidayListResult').first;
        final innerXml = resultNode.innerText;
        final List<dynamic> result = jsonDecode(innerXml);
        // log('get all holiday Sent Response: ${result}');
        return result;
      }
      return null;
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

  static getAllEmployee() async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Employee_List_For_HolidayList xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
    </Employee_List_For_HolidayList>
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
            'SOAPAction': 'http://tempuri.org/Employee_List_For_HolidayList',
          },
          validateStatus: (status) => true,
        ),
      );
      // log(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document
            .findAllElements('Employee_List_For_HolidayListResult')
            .first;
        final innerXml = resultNode.innerText;
        final List<dynamic> result = jsonDecode(innerXml);
        // log('get all Employee Sent Response: ${result}');
        return result;
      }
      return null;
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

  static insertHoliday(HolidayMasterApiModal val) async {
    final String soapEnvelope = '''
 <soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Insert_Holiday xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.employeeCode}</username>
      <Empid>${val.employeeId}</Empid>
      <holidayname>${val.holidayName}</holidayname>
      <HolidayDate>${val.dateSelected}</HolidayDate>
      <holidaydesc>${val.description}</holidaydesc>
    </Insert_Holiday>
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
            'SOAPAction': 'http://tempuri.org/Insert_Holiday',
          },
          validateStatus: (status) => true,
        ),
      );
      // log(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Insert_HolidayResult').first;
        final innerXml = resultNode.innerText;

        // log('Insert holiday Sent Response: ${innerXml}');
        return innerXml.contains("Inserted") ? true : innerXml;
      }
      return false;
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

  static updateHoliday(HolidayMasterApiModal val) async {
    final String soapEnvelope = '''
 <soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Update_Holiday xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.employeeCode}</username>
      <HolidayID>${val.id}</HolidayID>
      <Empid>${val.employeeId}</Empid>
      <holidayname>${val.holidayName}</holidayname>
      <HolidayDate>${val.dateSelected}</HolidayDate>
      <holidaydesc>${val.description}</holidaydesc>
    </Update_Holiday>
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
            'SOAPAction': 'http://tempuri.org/Update_Holiday',
          },
          validateStatus: (status) => true,
        ),
      );
      // log(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Update_HolidayResult').first;
        final innerXml = resultNode.innerText;

        // log('update holiday Sent Response: ${innerXml}');
        return innerXml.contains("Updated") ? true : innerXml;
      }
      return false;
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

  static deleteHoliday(HolidayMasterDeleteApiModal val) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Delete_Holiday xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.employeeCode}</username>
      <HolidayID>${val.id}</HolidayID>
    </Delete_Holiday>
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
            'SOAPAction': 'http://tempuri.org/Delete_Holiday',
          },
          validateStatus: (status) => true,
        ),
      );
      // log(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Delete_HolidayResult').first;
        final innerXml = resultNode.innerText;

        // log('delete holiday Sent Response: ${innerXml}');
        return innerXml.contains("Deleted") ? true : innerXml;
      }
      return false;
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

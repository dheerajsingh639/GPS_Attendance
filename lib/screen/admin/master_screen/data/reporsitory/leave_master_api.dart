import 'dart:async';

import 'package:biometrics/screen/admin/master_screen/data/model/leave_master/leave_master_api_modal.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/leave_master/leave_master_delete_model.dart';
import 'package:dio/dio.dart';
import 'package:xml/xml.dart' as xml;
import 'dart:convert';

import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/constants.dart';

class LeaveMasterApi {
  static Future<dynamic> getAllLeave() async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <LeaveTypeList xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
    </LeaveTypeList>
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
            'SOAPAction': 'http://tempuri.org/LeaveTypeList',
          },
          validateStatus: (status) => true,
        ),
      );

      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document.findAllElements('LeaveTypeListResult').first;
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

  static insertLeave(LeaveMasterApiModal val) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Insert_Leave xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.employeeCode}</username>
      <LtypeCode>${val.leaveCode}</LtypeCode>
      <LTypeName>${val.leaveName}</LTypeName>
      <WeekOFF>${val.weekOff}</WeekOFF>
      <Holiday>${val.isHoliday}</Holiday>
      <isAccrual>${val.isAccrual}</isAccrual>
      <AccrualType>${val.accrualType}</AccrualType>
      <Paid>${val.isPaid}</Paid>
    </Insert_Leave>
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
            'SOAPAction': 'http://tempuri.org/Insert_Leave',
          },
          validateStatus: (status) => true,
        ),
      );
      // log(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document.findAllElements('Insert_LeaveResult').first;
        final innerXml = resultNode.innerText;

        return innerXml.contains("New") ? true : innerXml;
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

  static updateLeave(LeaveMasterApiModal val) async {
    //print("weeekly off value=${val.weekOff}");
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Update_Leave xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.employeeCode}</username>
      <LeaveTypeID>${val.id}</LeaveTypeID>
      <LtypeCode>${val.leaveCode}</LtypeCode>
      <LTypeName>${val.leaveName}</LTypeName>
      <WeekOFF>${val.weekOff}</WeekOFF>
      <Holiday>${val.isHoliday}</Holiday>
      <isAccrual>${val.isAccrual}</isAccrual>
      <AccrualType>${val.accrualType}</AccrualType>
      <Paid>${val.isPaid}</Paid>
    </Update_Leave>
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
            'SOAPAction': 'http://tempuri.org/Update_Leave',
          },
          validateStatus: (status) => true,
        ),
      );
      // log(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document.findAllElements('Update_LeaveResult').first;
        final innerXml = resultNode.innerText;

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

  static deleteLeave(LeaveMasterDeleteModel val) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Delete_Leave xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.employeeCode}</username>
      <LeaveTypeID>${val.id}</LeaveTypeID>
    </Delete_Leave>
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
            'SOAPAction': 'http://tempuri.org/Delete_Leave',
          },
          validateStatus: (status) => true,
        ),
      );
      // log(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document.findAllElements('Delete_LeaveResult').first;
        final innerXml = resultNode.innerText;

        return innerXml.contains("Deleted") ? true : innerXml;
      }
      return false;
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
}

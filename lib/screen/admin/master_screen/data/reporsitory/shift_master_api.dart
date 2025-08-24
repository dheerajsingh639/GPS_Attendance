import 'dart:async';
import 'dart:convert';

import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/shift_master/shift_master_api_modal.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/shift_master/shift_master_delete_api_modal.dart';
import 'package:dio/dio.dart';
import 'package:xml/xml.dart' as xml;

class ShiftMasterApi {
  static getAllShift() async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Select_All_shift_details xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
    </Select_All_shift_details>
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
            'SOAPAction': 'http://tempuri.org/Select_All_shift_details',
          },
          validateStatus: (status) => true,
        ),
      );
      // log(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Select_All_shift_detailsResult').first;
        final innerXml = resultNode.innerText;
        final List<dynamic> result = jsonDecode(innerXml);
        // log('get all Shift Sent Response: ${result}');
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

  static getAllHalfDayShift() async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Bind_Shift_List xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
    </Bind_Shift_List>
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
            'SOAPAction': 'http://tempuri.org/Bind_Shift_List',
          },
          validateStatus: (status) => true,
        ),
      );
      // log(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Bind_Shift_ListResult').first;
        final innerXml = resultNode.innerText;
        final List<dynamic> result = jsonDecode(innerXml);
        // log('get all half Day Shift Sent Response: ${result}');
        return result;
      }
      return [];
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

  static Future<bool> insertShift(ShiftMasterApiModal val) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Insert_Shift xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.employeeCode}</username>
      <Shiftcode>${val.shiftCode}</Shiftcode>
      <Starttime>${val.startTime}</Starttime>
      <Endtime>${val.endTime}</Endtime>
      <Duration>${val.duration}</Duration>
      <IsNightShift>${val.isNightShift}</IsNightShift>
      <FirstWeeklyOff>${val.firstWeeklyOff}</FirstWeeklyOff>
      <SecondWeeklyOff>${val.secondWeeklyOff}</SecondWeeklyOff>
      <SecondWOType>${val.secondWOType}</SecondWOType>
      <HalfDayShift>${val.halfDayShift}</HalfDayShift>
      <SecondWeekOffDays>${val.secondWeekOffDays}</SecondWeekOffDays>
      <RemoveDuplicatePunch>${val.removeDuplicatePunch}</RemoveDuplicatePunch>
      <MaxEarlyHourAllow>${val.maxEarlyHourAllow}</MaxEarlyHourAllow>
      <MaxOTAllow>${val.maxOTAllow}</MaxOTAllow>
      <NoofPresentforWeeklyOff>${val.noofPresentforWeeklyOff}</NoofPresentforWeeklyOff>
      <OTCalculation>${val.oTCalculation}</OTCalculation>
      <WorkingCalculation>${val.workingCalculation}</WorkingCalculation>
      <SinglePunchPolicy>${val.singlePunchPolicy}</SinglePunchPolicy>
      <AAA>${val.aAA}</AAA>
      <LWOL>${val.lWOL}</LWOL>
    </Insert_Shift>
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
            'SOAPAction': 'http://tempuri.org/Insert_Shift',
          },
          validateStatus: (status) => true,
        ),
      );
      //print(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document.findAllElements('Insert_ShiftResult').first;
        final innerXml = resultNode.innerText;

        //print('add Shift Sent Response: ${innerXml}');
        return innerXml.contains("New");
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
      return false;
    }
  }

  static Future<bool> deleteShift(ShiftMasterDeleteApiModal val) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Delete_Shift xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.userName}</username>
      <ShiftId>${val.id}</ShiftId>
    </Delete_Shift>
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
            'SOAPAction': 'http://tempuri.org/Delete_Shift',
          },
          validateStatus: (status) => true,
        ),
      );
      //print(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document.findAllElements('Delete_ShiftResult').first;
        final innerXml = resultNode.innerText;

        //print('delete Shift Sent Response: ${innerXml}');
        return innerXml.contains("deleted");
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
      return false;
    }
  }

  static Future<bool> updateShift(ShiftMasterApiModal val) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Update_Shift xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.employeeCode}</username>
      <shiftID>${val.id}</shiftID>
      <Shiftcode>${val.shiftCode}</Shiftcode>
      <Starttime>${val.startTime}</Starttime>
      <Endtime>${val.endTime}</Endtime>
      <Duration>${val.duration}</Duration>
      <IsNightShift>${val.isNightShift}</IsNightShift>
      <FirstWeeklyOff>${val.firstWeeklyOff}</FirstWeeklyOff>
      <SecondWeeklyOff>${val.secondWeeklyOff}</SecondWeeklyOff>
      <SecondWOType>${val.secondWOType}</SecondWOType>
      <HalfDayShift>${val.halfDayShift}</HalfDayShift>
      <SecondWeekOffDays>${val.secondWeekOffDays}</SecondWeekOffDays>
      <RemoveDuplicatePunch>${val.removeDuplicatePunch}</RemoveDuplicatePunch>
      <MaxEarlyHourAllow>${val.maxEarlyHourAllow}</MaxEarlyHourAllow>
      <MaxOTAllow>${val.maxOTAllow}</MaxOTAllow>
      <NoofPresentforWeeklyOff>${val.noofPresentforWeeklyOff}</NoofPresentforWeeklyOff>
      <OTCalculation>${val.oTCalculation}</OTCalculation>
      <WorkingCalculation>${val.workingCalculation}</WorkingCalculation>
      <SinglePunchPolicy>${val.singlePunchPolicy}</SinglePunchPolicy>
      <AAA>${val.aAA}</AAA>
      <LWOL>${val.lWOL}</LWOL>
    </Update_Shift>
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
            'SOAPAction': 'http://tempuri.org/Update_Shift',
          },
          validateStatus: (status) => true,
        ),
      );
      //print(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document.findAllElements('Update_ShiftResult').first;
        final innerXml = resultNode.innerText;
        //print('update Shift Sent Response: ${innerXml}');
        return innerXml.contains("Updated");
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
      return false;
    }
  }
}

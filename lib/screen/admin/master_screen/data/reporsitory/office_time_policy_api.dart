import 'dart:async';
import 'dart:convert';
import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/office_time_policy/office_time_delete_api_modal.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/office_time_policy/office_time_policy_api_modal.dart';
import 'package:dio/dio.dart';
import 'package:xml/xml.dart' as xml;

class OfficeTimePolicyApi {
  static getAllPolicy() async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Select_OfficeTimePolicy_details xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
    </Select_OfficeTimePolicy_details>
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
            'SOAPAction': 'http://tempuri.org/Select_OfficeTimePolicy_details',
          },
          validateStatus: (status) => true,
        ),
      );
      // log(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document
            .findAllElements('Select_OfficeTimePolicy_detailsResult')
            .first;
        final innerXml = resultNode.innerText;
        final List<dynamic> result = jsonDecode(innerXml);
        // log('get all office time policy Sent Response: ${result}');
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

  static insertPolicy(OfficeTimePolicyApiModal val) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Insert_OfficeTimePolicy xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.employeeCode}</username>
      <OfficeTimePolicyName>${val.policyName}</OfficeTimePolicyName>
      <LateHour>${val.lateHour}</LateHour>
      <EarlyHour>${val.earlyHour}</EarlyHour>
      <PresentDuration>${val.presentHour}</PresentDuration>
      <HalfDayWorkHour>${val.halfDayWorkHour}</HalfDayWorkHour>
      <RequiredPunch>${val.requiredPunch}</RequiredPunch>
      <SinglePunchValue>${val.singlePunchValue}</SinglePunchValue>
      <LateSettingEnable>${val.lateSettingEnable}</LateSettingEnable>
      <NoOfLateInAMonth>${val.noofLateInAMonth}</NoOfLateInAMonth>
      <MarkifLate>${val.markIfLate}</MarkifLate>
      <Latetime>${val.lateTime}</Latetime>
      <IgnoreOTSetting>${val.ignoreOtSetting}</IgnoreOTSetting>
      <EnableShowLunchAsOt>${val.enableShowLunchAsOT}</EnableShowLunchAsOt>
    </Insert_OfficeTimePolicy>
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
            'SOAPAction': 'http://tempuri.org/Insert_OfficeTimePolicy',
          },
          validateStatus: (status) => true,
        ),
      );
      // log(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Insert_OfficeTimePolicyResult').first;
        final innerXml = resultNode.innerText;

        // log('insert office time policy Sent Response: ${innerXml}');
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

  static updatePolicy(OfficeTimePolicyApiModal val) async {
    //print("---required punch in Day----${val.requiredPunch}");
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Update_OfficeTimePolicy xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.employeeCode}</username>
      <OTimePoliceId>${val.id}</OTimePoliceId>
      <OfficeTimePolicyName>${val.policyName}</OfficeTimePolicyName>
      <LateHour>${val.lateHour}</LateHour>
      <EarlyHour>${val.earlyHour}</EarlyHour>
      <PresentDuration>${val.presentHour}</PresentDuration>
      <HalfDayWorkHour>${val.halfDayWorkHour}</HalfDayWorkHour>
      <RequiredPunch>${val.requiredPunch}</RequiredPunch>
      <SinglePunchValue>${val.singlePunchValue}</SinglePunchValue>
      <LateSettingEnable>${val.lateSettingEnable}</LateSettingEnable>
      <NoOfLateInAMonth>${val.noofLateInAMonth}</NoOfLateInAMonth>
      <MarkifLate>${val.markIfLate}</MarkifLate>
      <Latetime>${val.lateTime}</Latetime>
      <IgnoreOTSetting>${val.ignoreOtSetting}</IgnoreOTSetting>
      <EnableShowLunchAsOt>${val.enableShowLunchAsOT}</EnableShowLunchAsOt>
    </Update_OfficeTimePolicy>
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
            'SOAPAction': 'http://tempuri.org/Update_OfficeTimePolicy',
          },
          validateStatus: (status) => true,
        ),
      );
      // log(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Update_OfficeTimePolicyResult').first;
        final innerXml = resultNode.innerText;

        // log('update office time policy Sent Response: ${innerXml}');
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

  static deletePolicy(OfficeTimeDeleteApiModal val) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Delete_OfficeTimePolicy xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.employeeCode}</username>
      <OTimePoliceId>${val.id}</OTimePoliceId>
    </Delete_OfficeTimePolicy>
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
            'SOAPAction': 'http://tempuri.org/Delete_OfficeTimePolicy',
          },
          validateStatus: (status) => true,
        ),
      );
      // log(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Delete_OfficeTimePolicyResponse').first;
        final innerXml = resultNode.innerText;

        // log('delete office time policy Sent Response: ${innerXml}');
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

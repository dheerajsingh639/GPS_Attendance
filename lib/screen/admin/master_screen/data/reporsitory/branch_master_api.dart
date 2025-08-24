import 'dart:async';
import 'dart:convert';

import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/branch_master/branch_master_api_modal.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:xml/xml.dart' as xml;

class BranchMasterApi {

  static Future<List<dynamic>> getAllBranch() async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Select_All_Branch xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
    </Select_All_Branch>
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
            'SOAPAction': 'http://tempuri.org/Select_All_Branch',
          },
          validateStatus: (status) => true,
        ),
      );
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Select_All_BranchResult').first;
        final innerXml = resultNode.innerText;
        final List<dynamic> result = jsonDecode(innerXml);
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
        errorMsg = "Unexpected error occurred: $e";
      }

      debugPrint("Branch API Error: $errorMsg");
      return [];
    }
  }

  static Future insertBranch(BranchMasterApiModal val) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Insert_Branch xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.employeeCode}</username>
      <CompanyNAme>${val.companyName}</CompanyNAme>
      <BranchName>${val.branchName}</BranchName>
      <BranchAddress>${val.address}</BranchAddress>
      <PhoneNo>${val.phone}</PhoneNo>
      <EmailId>${val.email}</EmailId>
      <lat>${val.lat}</lat>
      <log>${val.long}</log>
      <Arera>${val.area}</Arera>
      <chk1>${val.chk}</chk1>
    </Insert_Branch>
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
            'SOAPAction': 'http://tempuri.org/Insert_Branch',
          },
          validateStatus: (status) => true,
        ),
      );
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Insert_BranchResult').first;
        final innerXml = resultNode.innerText;

        //print('insert Branch Sent Response: ${innerXml}');
        return innerXml.contains("Inserted") ? true : innerXml;
      }
      return "Error while inserting Branch";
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

  static Future updateBranch(BranchMasterApiModal val) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <update_Branch xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.employeeCode}</username>
      <CompanyID>${val.id}</CompanyID>
      <CompanyNAme>${val.companyName}</CompanyNAme>
      <BranchName>${val.branchName}</BranchName>
      <BranchAddress>${val.address}</BranchAddress>
      <PhoneNo>${val.phone}</PhoneNo>
      <EmailId>${val.email}</EmailId>
      <lat>${val.lat}</lat>
      <log>${val.long}</log>
      <Arera>${val.area}</Arera>
      <chk1>${val.chk}</chk1>
    </update_Branch>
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
            'SOAPAction': 'http://tempuri.org/update_Branch',
          },
          validateStatus: (status) => true,
        ),
      );
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('update_BranchResult').first;
        final innerXml = resultNode.innerText;

        //print('update Branch Sent Response: ${innerXml}');
        return innerXml.contains("Success") ? true : innerXml;
      }
      return "Error while Updating Branch";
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

  static Future deleteBranch(String id) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Delete_Branch xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
      <BranchID>$id</BranchID>
    </Delete_Branch>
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
            'SOAPAction': 'http://tempuri.org/Delete_Branch',
          },
          validateStatus: (status) => true,
        ),
      );
      //print('delete Branch Sent Response: ${{response.data}}');
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Delete_BranchResult').first;
        final innerXml = resultNode.innerText;

        //print('delete Branch Sent Response: ${innerXml}');
        return innerXml.contains("Delete") ? true : innerXml;
      }
      return "Error while Deleting Branch";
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

import 'dart:async';
import 'dart:convert';

import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/company_master/company_master_insert_company_model.dart';
import 'package:dio/dio.dart';
import 'package:xml/xml.dart' as xml;

class CompanyMasterApi {
  static getAllCompany() async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Select_All_Company xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
    </Select_All_Company>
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
            'SOAPAction': 'http://tempuri.org/Select_All_Company',
          },
          validateStatus: (status) => true,
        ),
      );
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Select_All_CompanyResult').first;
        final innerXml = resultNode.innerText;
        final List<dynamic> result = jsonDecode(innerXml);
        //print('get all company Sent Response: ${result}');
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

  static insertCompany(CompanyMasterInsertCompanyModel val) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Insert_Company xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.userName}</username>
      <CompanyNAme>${val.companyName}</CompanyNAme>
      <addresss>${val.address}</addresss>
      <Phoneno>${val.phone}</Phoneno>
    </Insert_Company>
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
            'SOAPAction': 'http://tempuri.org/Insert_Company',
          },
          validateStatus: (status) => true,
        ),
      );
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Insert_CompanyResult').first;
        final innerXml = resultNode.innerText;

        //print('get insert company Sent Response: ${innerXml}');
        if (innerXml == "Message: Your Record Successfully Saved") {
          return true;
        } else {
          return false;
        }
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

  static updateCompany(CompanyMasterInsertCompanyModel val) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Update_Company xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.userName}</username>
      <CompanyID>${val.companyId}</CompanyID>
      <CompanyNAme>${val.companyName}</CompanyNAme>
      <addresss>${val.address}</addresss>
      <Phoneno>${val.phone}</Phoneno>
    </Update_Company>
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
            'SOAPAction': 'http://tempuri.org/Update_Company',
          },
          validateStatus: (status) => true,
        ),
      );
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Update_CompanyResult').first;
        final innerXml = resultNode.innerText;

        //print('update company Sent Response: ${innerXml}');
        if (innerXml.contains("Success")) {
          return true;
        } else {
          return false;
        }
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

  static deleteCompany(int id) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Delete_Company xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
      <CompanyID>${id.toString()}</CompanyID>
    </Delete_Company>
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
            'SOAPAction': 'http://tempuri.org/Delete_Company',
          },
          validateStatus: (status) => true,
        ),
      );
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Delete_CompanyResult').first;
        final innerXml = resultNode.innerText;

        //print('delete company  Response: ${innerXml}');
        if (innerXml.contains("Delete")) {
          return true;
        } else {
          return false;
        }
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

import 'dart:convert';
import 'package:biometrics/global/constants.dart';
import 'package:dio/dio.dart';
import 'package:biometrics/global/base_url.dart';
import 'package:xml/xml.dart' as xml;

class AdminTeamAttendanceApi {
  static getAllEmployee() async {
    final soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <EmployeeListwithdetails xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
    </EmployeeListwithdetails>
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
            'SOAPAction': 'http://tempuri.org/EmployeeListwithdetails',
          },
          validateStatus: (status) => true,
        ),
      );
      // ////print(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('EmployeeListwithdetailsResult').first;
        final innerXml = resultNode.innerText;
        final List<dynamic> result = jsonDecode(innerXml);
        //log("Get all employyee list $result");
        // List<AdminGpsReportModal> ret = [];

        // ////print(ret[0].employeeName);
        // return ret;
        return result;
      }
      return "Error While Getting Data";
    } catch (e) {
      ////print("error in gps punch: $e");
      return e.toString();
    }
  }
}

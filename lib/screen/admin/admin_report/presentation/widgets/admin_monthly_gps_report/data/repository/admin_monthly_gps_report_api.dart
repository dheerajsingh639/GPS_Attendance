import 'dart:async';

import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_gps_report/data/model/admin_monthly_gps_report_api_model.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_gps_report/data/model/admin_monthly_gps_report_model.dart';
import 'package:dio/dio.dart';
import 'package:xml/xml.dart' as xml;

class AdminMonthlyGpsReportApi {

  static Future<dynamic> getMonthlyGpsReport(AdminMonthlyGpsReportModel val) async {
    final soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Gps_Monthly_Report xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
      <fromDate>${val.fromDate}</fromDate>
      <todate>${val.toDate}</todate>
      <Empcode>${val.empCode}</Empcode>
    </Gps_Monthly_Report>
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
            'SOAPAction': 'http://tempuri.org/Gps_Monthly_Report',
          },
          validateStatus: (status) => true,
        ),
      );

      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document.findAllElements('Gps_Monthly_ReportResult').first;
        final innerXml = resultNode.innerText;

        final innerDocument = xml.XmlDocument.parse(innerXml);
        List<AdminMonthlyGpsReportApiModel> ret = [];

        for (var sharad in innerDocument.findAllElements("sharad")) {
          final empCode = sharad.findElements("Empcode").first.text;
          final empName = sharad.findElements("empname").first.text;
          final image = sharad.findElements("Imagepath").isNotEmpty
              ? sharad.findElements("Imagepath").first.text
              : "";
          String? dept = sharad.findElements("dept_name").isNotEmpty
              ? sharad.findElements("dept_name").first.text
              : "";
          String? desig = sharad.findElements("Designation").isNotEmpty
              ? sharad.findElements("Designation").first.text
              : "";
          String? lat = sharad.findElements("lat").isNotEmpty
              ? sharad.findElements("lat").first.text
              : "";
          String? long = sharad.findElements("long").isNotEmpty
              ? sharad.findElements("long").first.text
              : "";
          String? location = sharad.findElements("Location").isNotEmpty
              ? sharad.findElements("Location").first.text
              : "";
          String? time = sharad.findElements("log_date").isNotEmpty
              ? sharad.findElements("log_date").first.text
              : "";
          String? remark = sharad.findElements("Remark1").isNotEmpty
              ? sharad.findElements("Remark1").first.text
              : "";

          final split = time.split(" ");
          final obj = AdminMonthlyGpsReportApiModel(
            image: image,
            remark: remark,
            empCode: empCode,
            dept: dept,
            designation: desig,
            name: empName,
            date: split[0],
            workingTime: null,
            convienceAmt: null,
            totalDistance: null,
            lat: lat,
            long: long,
            location: location,
            time: split[1],
          );
          ret.add(obj);
        }
        return ret;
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
}

import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_daily_report/data/model/admin_daily_present_modal.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_daily_report/data/model/admin_daily_report_api_modal.dart';
import 'package:dio/dio.dart';
import 'package:xml/xml.dart' as xml;

class AdminMonthlyReportApi {
  static getMonthlyReport(AdminDailyReportApiModal val) async {
    // ////print(val.date);
    // ////print(val.coorperateId);
    // ////print(val.userName);
    final soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <MonthlyAttendance xmlns="http://tempuri.org/">
      <loginname>${val.coorperateId}</loginname>
      <username>${val.userName}</username>
      <Date1>${val.date}</Date1>
    </MonthlyAttendance>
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
            'SOAPAction': 'http://tempuri.org/MonthlyAttendance',
          },
          validateStatus: (status) => true,
        ),
      );
      ////print(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('MonthlyAttendanceResult').first;
        final innerXml = resultNode.innerText;
        final innerDocument = xml.XmlDocument.parse(innerXml);
        // ////print(innerDocument);
        List<AdminDailyPresentModal> ret = [];
        for (var sharad in innerDocument.findAllElements("sharad")) {
          final empCode = sharad.findElements("EmpCode");
          final empName = sharad.findElements("EmployeeName");
          final status = sharad.findElements("Status");
          String? inTime = sharad.findElements("In1").first.text;
          String? outTime = sharad.findElements("Out1").first.text;
          String? hoursWorks = sharad.findElements("HoursWorks").first.text;

          final obj = AdminDailyPresentModal(
            employeeCode: empCode.first.text,
            employeeName: empName.first.text,
            status: status.first.text,
            inTime: inTime,
            outTime: outTime,
            hoursWorks: hoursWorks,
          );
          ret.add(obj);
        }
        // ////print(ret!.employeeName);
        return ret;
      }
    } catch (e) {
      ////print("error in daily present: $e");
    }
  }
}

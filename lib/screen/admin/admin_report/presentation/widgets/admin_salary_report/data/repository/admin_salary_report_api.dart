import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_daily_report/data/model/admin_daily_report_api_modal.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_salary_report/data/model/admin_salary_report_modal.dart';
import 'package:dio/dio.dart';
import 'package:xml/xml.dart' as xml;

class AdminSalaryReportApi {
  static getSalaryReport(AdminDailyReportApiModal val) async {
    ////print(val.date);
    // ////print(val.coorperateId);
    // ////print(val.userName);
    final soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <MonthlySalary xmlns="http://tempuri.org/">
      <loginname>${val.coorperateId}</loginname>
      <username>${val.userName}</username>
      <Date1>${val.date}</Date1>
    </MonthlySalary>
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
            'SOAPAction': 'http://tempuri.org/MonthlySalary',
          },
          validateStatus: (status) => true,
        ),
      );
      // ////print(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('MonthlySalaryResult').first;
        final innerXml = resultNode.innerText;
        final innerDocument = xml.XmlDocument.parse(innerXml);
        // ////print(innerDocument);
        List<AdminSalaryReportModal> ret = [];
        for (var sharad in innerDocument.findAllElements("sharad")) {
          final String empCode = sharad.findElements("empcode").first.text;
          final String employeeName = sharad.findElements("empname").first.text;
          String? present = sharad.findElements("Present").first.text;
          String? absent = sharad.findElements("Absent").first.text;
          final status = sharad.findElements("Status").first.text;
          String? salary = sharad.findElements("HoursWorks").first.text;

          final obj = AdminSalaryReportModal(
              employeeCode: empCode,
              employeeName: employeeName,
              present: present,
              absent: absent,
              status: status,
              salary: salary);
          ret.add(obj);
        }
        // ////print(ret[0].employeeName);
        return ret;
      }
    } catch (e) {
      ////print("error in salary report: $e");
    }
  }
}

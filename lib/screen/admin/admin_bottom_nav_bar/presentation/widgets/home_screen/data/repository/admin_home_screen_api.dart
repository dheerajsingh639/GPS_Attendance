import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/constants.dart';
import 'package:dio/dio.dart';
import 'package:xml/xml.dart' as xml;

class AdminHomeScreenApi {
  static getEmployeesCount(String deviceToken) async {
    // print("att count called at ${DateTime.now()}");
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <AttendanceCount_new xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
      <DeviceToken>$deviceToken</DeviceToken>
    </AttendanceCount_new>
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
            'SOAPAction': 'http://tempuri.org/AttendanceCount_new',
          },
          validateStatus: (status) => true,
        ),
      );
      // log("base url-${ApiConstants.baseUrl}");
      // log("-${dio.options.baseUrl}-${response.data}");
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('AttendanceCount_newResult').first;
        List<String> ret = [];
        for (var ele in resultNode.children) {
          // ////print(ele.text);
          ret.add(ele.text);
        }
        // ////print(ret);
        // final innerXml = resultNode.innerText;

        // ////print('get all employee Sent Response: ${ret}');
        return [ret[2], ret[0], ret[1], ret[3], ret[4], ret[5], ret[6]];
        // return AdminHomeAttendanceDetails(
        //     totalPresent: ret[0],
        //     totalAbsent: ret[1],
        //     totalEmp: ret[2],
        //     totalLate: ret[3],
        //     licenseRemaining: ret[4]);
      }
      return "Error while Getting Employees count with \nLoginName: ${AppConstants.employeeLoginName}\nEmployeeCode:${AppConstants.employeeCode}";
    } catch (e) {
      ////print("error in getting all employees count= $e");
      return "Something went wrong";
    }
  }
}

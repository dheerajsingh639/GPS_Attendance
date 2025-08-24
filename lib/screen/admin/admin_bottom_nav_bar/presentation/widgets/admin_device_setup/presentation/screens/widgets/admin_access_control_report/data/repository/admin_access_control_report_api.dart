import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_access_control_report/data/model/admin_access_control_model.dart';
import 'package:dio/dio.dart';
import 'package:xml/xml.dart' as xml;

class AdminAccessControlReportApi {
  static assignValidity(AdminAccessControlModel val) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Upload_User_dateValidity xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.userName}</username>
      <SerialNumber>${val.serialNo}</SerialNumber>
      <DeviceModelNo>${val.modelNo}</DeviceModelNo>
      <Empid>${val.empId}</Empid>
      <ValidityStart>${val.validityStart}</ValidityStart>
      <ValidityEnd>${val.validityEnd}</ValidityEnd>
    </Upload_User_dateValidity>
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
            'SOAPAction': 'http://tempuri.org/Upload_User_dateValidity',
          },
          validateStatus: (status) => true,
        ),
      );
      // ////print("thano preshnam? ${response.data}");
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Upload_User_dateValidityResult').first;
        final innerXml = resultNode.innerText;
        // final List<dynamic> result = jsonDecode(innerXml);
        // log('get all Device Sent Response: ${innerXml}');
        return innerXml.contains("Successfully") ? true : innerXml;
      }
      return "Error while connecting device";
    } catch (e) {
      ////print("error in connecting all device= $e");
      return e.toString();
    }
  }
}

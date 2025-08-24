import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_settings/data/model/admin_change_password_model.dart';
import 'package:dio/dio.dart';
import 'package:xml/xml.dart' as xml;

class AdminSettingsApi {
  static logout() async {
    final soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Log_Out xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
      <pwd></pwd>
      <UserType>${AppConstants.userType}</UserType>
    </Log_Out>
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
            'SOAPAction': 'http://tempuri.org/Log_Out',
          },
          validateStatus: (status) => true,
        ),
      );
      // ////print(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document.findAllElements('Log_OutResult').first;
        final innerXml = resultNode.innerText;
        ////print(innerXml);
        return innerXml == "1" ? true : false;
      }
      return "Error while Loging out";
    } catch (e) {
      ////print("error in daily present: $e");
      e.toString();
    }
  }

  static changePassword(AdminChangePasswordModel val) async {
    final soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <ChangePassword xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.userName}</username>
      <oldpwd>${val.oldPassword}</oldpwd>
      <newpwd>${val.newPassword}</newpwd>
      <logintype>${val.userType}</logintype>
    </ChangePassword>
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
            'SOAPAction': 'http://tempuri.org/ChangePassword',
          },
          validateStatus: (status) => true,
        ),
      );
      ////print(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('ChangePasswordResult').first;
        final innerXml = resultNode.innerText;
        ////print(innerXml);
        return innerXml.contains("Successfully ") ? true : innerXml;
      }
      return "Error while changing password";
    } catch (e) {
      ////print("error in changing password: $e");
      e.toString();
    }
  }
}

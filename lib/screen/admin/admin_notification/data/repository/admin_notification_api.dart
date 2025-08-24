import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/constants.dart';
import 'package:dio/dio.dart';
import 'package:xml/xml.dart' as xml;

class AdminNotificationApi {
  static Future<dynamic> sendFirebaseToken(
    String firebaseToken,
  ) async {
    final String soapEnvelope = '''
     <soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <RegisterAdminforNotification xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
      <Mobileno></Mobileno>
      <DeviceToken>$firebaseToken</DeviceToken>
      <type>1</type>
    </RegisterAdminforNotification>
  </soap:Body>
</soap:Envelope>
    ''';
    // print("firebase token=$firebaseToken");
    try {
      Response response = await dio.post(
        '',
        data: soapEnvelope,
        options: Options(
          headers: {
            'Content-Type': 'text/xml; charset=utf-8',
            'SOAPAction': 'http://tempuri.org/RegisterAdminforNotification',
          },
        ),
      );
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document
            .findAllElements('RegisterAdminforNotificationResult')
            .first;
        // print('Firebase token sent successfully. Response: ${resultNode.text}');
        // print("not  called at ${DateTime.now()}");

        return resultNode.text == "Done" ? true : resultNode.text;
      }
      return "error while sending firebase token with status code ${response.statusCode}";
    } catch (e) {
      ////print('Error sending Firebase token: $e');
      return e.toString();
    }
  }
}

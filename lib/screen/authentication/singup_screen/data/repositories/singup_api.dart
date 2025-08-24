import 'dart:async';

import 'package:biometrics/global/base_url.dart';
import 'package:dio/dio.dart';
import 'package:xml/xml.dart' as xml;

class singupApi {
  static Future<void> sendOtp(String emailController, phoneController) async {
    final String soapEnvelope = '''
      <soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
        <soap:Body>
          <GetOtp xmlns="http://tempuri.org/">
            <txtemail>$emailController</txtemail>
            <txtphone>$phoneController</txtphone>
            <keys>$staticKey</keys>
          </GetOtp>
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
            'SOAPAction': 'http://tempuri.org/GetOtp',
          },
        ),
      );
      response;
      ////print('OTP Sent Response: ${response.data}');
    } catch (e) {
      ////print('Error sending OTP: $e');
    }
  }

  static Future<bool> verifyOtp(String emailController, String phoneController,
      String otpController) async {
    final String soapEnvelope = '''
    <soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
      <soap:Body>
        <VerifyOtp xmlns="http://tempuri.org/">
          <txtemail>$emailController</txtemail>
          <txtphone>$phoneController</txtphone>
          <Otp>$otpController</Otp>
          <keys>$staticKey</keys>
        </VerifyOtp>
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
            'SOAPAction': 'http://tempuri.org/VerifyOtp',
          },
        ),
      );
      ////print('OTP Verification Response: ${response.data}');

      if (response.data.contains("<VerifyOtpResult>1</VerifyOtpResult>")) {
        return true;
      } else {
        ////print("OTP verification failed");
        return false;
      }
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
      return false;
    }
  }

  static Future<bool> registerUser(
      {required String companyNameController,
      required String phoneController,
      required String emailController,
      required String corporateIdController,
      // loginNameController,
      required String usernameController,
      required String passwordController}) async {
    // final String soapEnvelope = '''
    //   <soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
    //     <soap:Body>
    //       <SignUp xmlns="http://tempuri.org/">
    //         <CompnayName>${companyNameController}</CompnayName>
    //         <address>Noida</address>
    //         <Email>${emailController}</Email>
    //         <Phone>${phoneController}</Phone>
    //         <loginname>${loginNameController}</loginname>
    //         <username>${usernameController}</username>
    //         <password>${passwordController}</password>
    //       </SignUp>
    //     </soap:Body>
    //   </soap:Envelope>
    // ''';
    // <CorporateID>${corporateIdController}</CorporateID>
    final String soapEnvelope = '''
 <soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <SignUp xmlns="http://tempuri.org/">
      <CompnayName>$companyNameController</CompnayName>
      <address>Noida</address>
      <Email>$emailController</Email>
      <Phone>$phoneController</Phone>
      <loginname>$corporateIdController</loginname>
      <username>$usernameController</username>
      <password>$passwordController</password>
    </SignUp>
  </soap:Body>
</soap:Envelope>''';
    try {
      Response response = await dio.post(
        '',
        data: soapEnvelope,
        options: Options(
          headers: {
            'Content-Type': 'text/xml; charset=utf-8',
            'SOAPAction': 'http://tempuri.org/SignUp',
          },
        ),
      );
      final document = xml.XmlDocument.parse(response.data);
      final resultNode = document.findAllElements('SignUpResult').first;
      final innerXml = resultNode.innerText;
      // final innerDocument = xml.XmlDocument.parse(innerXml);
      ////print('Registration Response: $innerXml');
      return innerXml == "Account Successfully Created";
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
      return false;
    }
  }
}

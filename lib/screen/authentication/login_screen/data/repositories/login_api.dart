import 'dart:async';

import 'package:biometrics/global/base_url.dart';

// import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/authentication/login_screen/data/model/employee_forget_password_api_model.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:xml/xml.dart' as xml;

import '../../../../../global/constants.dart';

class LoginApi {
  static Future<List<dynamic>> login(
      String loginName, String userName, String password) async {
    final String soapEnvelope = '''
  <soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
    <soap:Body>
      <LoginNew xmlns="http://tempuri.org/">
        <loginname>$loginName</loginname>
        <username>$userName</username>
        <pwd>$password</pwd>
      </LoginNew>
    </soap:Body>
  </soap:Envelope>
  ''';

    try {
      final response = await dioLogin.post(
        '',
        data: soapEnvelope,
        options: Options(
          headers: {
            'Content-Type': 'text/xml; charset=utf-8',
            'SOAPAction': 'http://tempuri.org/LoginNew',
          },
        ),
      );

      if (response.statusCode == 200) {
        print("======= RAW LOGIN RESPONSE =======");
        print(response.data);
        print("=================================");

        final document = xml.XmlDocument.parse(response.data);
        final loginResult = document
            .findAllElements('LoginNewResult')
            .first
            .findAllElements('string')
            .map((node) => node.text)
            .toList();

        print("Parsed Login Result: $loginResult");

        if (loginResult.isNotEmpty && loginResult[0] != "no") {
          final userType = loginResult[1];
          final employeeName = loginResult[2];
          final message = loginResult.length > 6 && loginResult[6].isNotEmpty
              ? loginResult[6]
              : "Login Successful";

          //  Store in SharedPreferences
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('loginName', loginName);
          await prefs.setString('userName', userName);
          await prefs.setString('userType', userType);
          await prefs.setString('employeName', employeeName);
          await prefs.setString('password', password);
          await prefs.setBool('isDomain', false);

          print(" Employee Name Stored: $employeeName");

          return [true, userType, employeeName, message];
        } else {
          return [false, "", "", "Invalid credentials. Please try again."];
        }
      } else {
        return [false, "", "", "Server error. Please try again later."];
      }
    } on DioError {
      return [false, "", "", "Network issue. Please check your internet connection."];
    } on TimeoutException {
      return [false, "", "", "Request timed out. Please try again."];
    } on FormatException {
      return [false, "", "", "Invalid response from server."];
    } catch (e) {
      return [false, "", "", "Unexpected error occurred. Please contact support."];
    }
  }




  static Future<List<dynamic>> domainLogin(
      String loginName, String userName, String password, String domain) async {
    final String soapEnvelope = '''
  <soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap/envelope/">
    <soap:Body>
      <LoginNew xmlns="http://tempuri.org/">
        <loginname>$loginName</loginname>
        <username>$userName</username>
        <pwd>$password</pwd>
      </LoginNew>
    </soap:Body>
  </soap:Envelope>
  ''';

    try {
      final dioDomain =
      Dio(BaseOptions(baseUrl: "http://$domain/Android_New.asmx"));

      Response response = await dioDomain.post(
        '',
        data: soapEnvelope,
        options: Options(
          headers: {
            'Content-Type': 'text/xml; charset=utf-8',
            'SOAPAction': 'http://tempuri.org/LoginNew',
          },
        ),
      );

      if (response.statusCode == 200) {
        print("======= RAW LOGIN RESPONSE =======");
        print(response.data);
        print("=================================");

        final document = xml.XmlDocument.parse(response.data);
        final loginResult = document
            .findAllElements('LoginNewResult')
            .first
            .findAllElements('string')
            .map((node) => node.text)
            .toList();

        if (loginResult.every((result) => result != "no")) {
          //  Successful login
          if (loginResult.length > 6 && loginResult[6].isNotEmpty) {
            return [true, loginResult[1], loginResult[6]];
          } else {
            return [true, loginResult[1], "Login Successful"];
          }
        } else {
          //  Invalid credentials
          if (loginResult.length > 6 && loginResult[6].isNotEmpty) {
            return [false, loginResult[1], loginResult[6]];
          } else {
            return [false, loginResult[1], "Invalid credentials. Please try again."];
          }
        }
      } else {
        return [false, "", "Server error. Please try again later."];
      }
    } on DioError catch (_) {
      return [false, "", "Network issue. Please check your internet connection."];
    } on TimeoutException {
      return [false, "", "Request timed out. Please try again."];
    } on FormatException {
      return [false, "", "Invalid response from server."];
    } catch (_) {
      return [false, "", "Unexpected error occurred. Please contact support."];
    }
  }


  static forgotPassword(EmployeeForgetPasswordApiModel val) async {
    ////print(val.mode);
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <forgetpassword xmlns="http://tempuri.org/">   
      <emailid>${val.value}</emailid>
        <mode>${val.mode}</mode>
     </forgetpassword>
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
            'SOAPAction': 'http://tempuri.org/forgetpassword',
          },
        ),
      );
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('forgetpasswordResponse').first;
        final innerXml = resultNode.innerText;
        if (innerXml == "This Email Address Found In Our Database") {
          return true;
        } else {
          return false;
        }
      }
    } catch(e)  {
      ////print("error in forgot password= $e");
    }
  }

  static mobileLogin(String mobile) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Login_fromMobile xmlns="http://tempuri.org/">
      <txtphone>$mobile</txtphone>
      <Otp></Otp>
      <keys>9760200500</keys>
    </Login_fromMobile>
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
            'SOAPAction': 'http://tempuri.org/Login_fromMobile',
          },
        ),
      );
      ////print(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Login_fromMobileResult').first;

        return (resultNode.children[2].text.contains("User Found"))
            ? resultNode.children[1].text
            : 404;
      }
      return false;
    } catch (e) {
      return e;
    }
  }
}
//9888428466

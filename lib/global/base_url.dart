import 'package:biometrics/global/constants.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiConstants {
  static const String baseUrlLogin =
      "http://onlinerealsoft.com:93/android_new.asmx";
  static String baseUrl = AppConstants.isDomain == true
      ? "${AppConstants.domain}"
      : "http://onlinerealsoft.com:93/android_new.asmx";
  static String baseImageUrl = "http://onlinerealsoft.com:93/";

  static const String mapKey = "AIzaSyDd5uN8GuQNb2T_JvlSGOpmxSvQRCLhhys";
}

void setBaseUrl(bool isAdmin) async {
  // log("${AppConstants.isDomain} - ithan set munne =${dio.options.baseUrl}");
  ApiConstants.baseUrl = AppConstants.isDomain == true
      ? "http://${AppConstants.domain}/android_new.asmx"
      : "http://onlinerealsoft.com:93/android_new.asmx";
  dio = Dio(BaseOptions(baseUrl: ApiConstants.baseUrl));
  ApiConstants.baseImageUrl =
      AppConstants.isDomain == null || AppConstants.isDomain == false
          ? "http://onlinerealsoft.com:93/"
          : "http://${AppConstants.domain}/";
  // log("ithan set shesham =${dio.options.baseUrl}");
  if (!isAdmin) {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("url", ApiConstants.baseUrl);
  }
}

Dio dio = Dio(BaseOptions(baseUrl: ApiConstants.baseUrl));
Dio dioLogin = Dio(BaseOptions(baseUrl: ApiConstants.baseUrlLogin));

const String staticKey = "9760200500";
//9760200500
//http://onlinerealsoft.com:93/

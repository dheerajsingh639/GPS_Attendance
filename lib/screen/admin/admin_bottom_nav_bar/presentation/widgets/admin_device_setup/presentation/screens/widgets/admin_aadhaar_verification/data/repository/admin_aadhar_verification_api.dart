import 'dart:io';

import 'package:dio/dio.dart';

class AdminAadharVerificationApi {
  static sendOtp({required String aadhaar}) async {
    try {
      final dio = Dio();
      final response = await dio.post(
          "https://api.cra.kychub.com/kyc/india/v3/initiate-aadhaar",
          data: {"aadhaar_no": aadhaar},
          options: Options(headers: {
            "Content-Type": "application/json",
            "authorization": "Bearer 895613e2-d443-42d8-be05-7b347bab616b"
          }));
      return response;
    } catch (e) {
      return e.toString();
    }
  }

  static verifyotp({required String refenrce, required String otp}) async {
    try {
      final dio = Dio();
      final respnse = await dio.post(
          "https://api.cra.kychub.com/kyc/india/v3/submit-aadhaar",
          data: {
            "share_code": "7222",
            "aadhaar_otp": otp,
            "reference_id": refenrce
          },
          options: Options(headers: {
            "Content-Type": "application/json",
            "authorization": "Bearer 895613e2-d443-42d8-be05-7b347bab616b"
          }));
      return respnse;
    } catch (e) {
      return e.toString();
    }
  }

  static faceMatch({required File image1, required File image2}) async {
    var formData = FormData.fromMap({
      'image1':
          await MultipartFile.fromFile(image1.path, filename: 'image1.png'),
      'image2':
          await MultipartFile.fromFile(image2.path, filename: 'image2.png'),
    });
    try {
      final dio = Dio();
      final respnse =
          await dio.post("https://api.cra.kychub.com/kyc/india/v2/face-match",
              data: formData,
              options: Options(
                headers: {
                  "Content-Type": "'multipart/form-data",
                  "authorization":
                      "Bearer 895613e2-d443-42d8-be05-7b347bab616b",
                },
                validateStatus: (status) => true,
              ));
      return respnse;
    } catch (e) {
      return e.toString();
    }
  }
}

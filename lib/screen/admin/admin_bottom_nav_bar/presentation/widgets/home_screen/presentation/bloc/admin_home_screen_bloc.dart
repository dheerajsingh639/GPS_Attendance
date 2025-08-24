import 'dart:async';
import 'dart:io';

import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/home_screen/data/repository/admin_home_screen_api.dart';
import 'package:biometrics/screen/admin/admin_notification/data/repository/admin_notification_api.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:shimmer/shimmer.dart';

part 'admin_home_screen_event.dart';
part 'admin_home_screen_state.dart';

class AdminHomeScreenBloc extends Bloc<AdminHomeScreenEvent, AdminHomeScreenState> {
  AdminHomeScreenBloc() : super(AdminHomeScreenInitialState()) {

    on<AdminHomeScreenGetEmployeesCountEvent>((event, emit) async {
      emit(AdminHomeScreenGettingEmployeesCountState());
      final isTokenRecieved = await initializeFirebaseMessaging();
      if (isTokenRecieved.runtimeType == bool) {
        dynamic isDone;
        if (AppConstants.isNotificationSended == true) {
          isDone = true;
        } else {
          isDone = await AdminNotificationApi.sendFirebaseToken(firebaseToken.toString());
          final shared = await SharedPreferences.getInstance();
          shared.setBool("Checked", true);
          await AppConstants.getEmployeeSharedPreferences();
        }
        if (isDone.runtimeType == bool) {
          final result = await AdminHomeScreenApi.getEmployeesCount(firebaseToken.toString());
          if (result.runtimeType == String) {
            emit(AdminHomeScreenGotEmployeesCountErrorState(msg: result));
          } else {
            timer?.cancel();
            attendanceDetails = result;
            emit(AdminHomeScreenGotEmployeesCountState(attendanceDetails: result));
            if (int.parse(attendanceDetails[5]) == 0) {
              await AppConstants.setEmployeeSharedPreferencesLogout();
              emit(AdminHomeScreenLogoutState());
            } else {
              if (int.parse(attendanceDetails[4]) < 1 && !isLoaded) {
                isLoaded = true;
                emit(AdminHomeScreenShowLicenseWarningState(msg: "Please Renew the License"));
              }

              if (int.parse(attendanceDetails[6]) == 1 && !isUpdateLoaded) {
                isUpdateLoaded = true;
                add(AdminHomeScreenUpdateProfileEvent());
              }
            }
          }
        }
      }
    });

    on<AdminHomeScreenGLicenseRenewEvent>((event, emit) async {
      try {
        await launchPayUrl();
      } catch (e) {
        emit(AdminHomeScreenShowLicenseRenewErrorState(msg: e.toString()));
      }
    });

    on<AdminHomeScreenUpdateProfileEvent>(
      (event, emit) => emit(AdminHomeScreenUpdatePopupState()),
    );

    on<AdminHomeScreenUpdateProfileClickedEvent>((event, emit) async {
      try {
        await launchUpdateUrl();
      } catch (e) {
        emit(AdminHomeScreenShowLicenseRenewErrorState(msg: e.toString()));
      }
    });
  }

  List<String> attendanceDetails = [];
  List<String> attendaceTitle = [
    "Total Employees",
    "Total Present",
    "Total Absent",
    "Total Late",
    "License Remaining :",
  ];
  bool isLoaded = false;
  bool isUpdateLoaded = false;
  bool notificationsAllowed = false;
  String? firebaseToken;
  Timer? timer;

  Future<void> launchPayUrl() async {
    isLoaded = false;
    final Uri url = Uri.parse("${ApiConstants.baseImageUrl}RssPayment.aspx?Tranid=1&loginname=${AppConstants.employeeLoginName}");
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }

  Future<void> launchUpdateUrl() async {
    isUpdateLoaded = false;
    final Uri url = Uri.parse("http://onlinerealsoft.com/Update_Details.aspx?DbName=${AppConstants.employeeLoginName}");
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }

  customDialog({
    required BuildContext context,
    required int index,
    required String msg,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
        content: Padding(
          padding: EdgeInsets.only(top: 10.h),
          child: Material(
            elevation: 5,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              padding: EdgeInsets.all(5.w),
              decoration: BoxDecoration(
                border: Border.all(color: const Color.fromARGB(255, 188, 188, 188)),
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: msg == "please update your information"
                  ? RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text: "Please Update Your\n",
                        style: GoogleFonts.roboto(
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                          letterSpacing: 1,
                          height: 1.5,
                          fontSize: 17.sp,
                        ),
                        children: [
                          TextSpan(
                            text: "Account Information",
                            style: GoogleFonts.roboto(
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                              fontSize: 13.sp,
                            ),
                          ),
                        ],
                      ),
                    )
                  : Text(
                      msg,
                      textAlign: TextAlign.center,
                    ),
            ),
          ),
        ),
        actionsAlignment: MainAxisAlignment.spaceBetween,
        actions: msg == "please update your information"
            ? [
                _dialogButton(
                  context: context,
                  label: "Process Next",
                  onTap: () {
                    Navigator.of(context).pop();
                    add(AdminHomeScreenUpdateProfileClickedEvent());
                  },
                ),
                _dialogButton(
                  context: context,
                  label: "cancel",
                  onTap: () {
                    if (index == 0) {
                      if (Platform.isAndroid) {
                        SystemNavigator.pop();
                      } else if (Platform.isIOS) {
                        exit(0);
                      }
                      Navigator.of(context).pop();
                    } else {
                      Navigator.of(context).pop();
                      isUpdateLoaded = false;
                    }
                  },
                ),
              ]
            : [
                TextButton(
                  onPressed: () {
                    if (index == 0) {
                      if (Platform.isAndroid) {
                        SystemNavigator.pop();
                      } else if (Platform.isIOS) {
                        exit(0);
                      }
                      Navigator.of(context).pop();
                    } else {
                      Navigator.of(context).pop();
                      isUpdateLoaded = false;
                    }
                  },
                  child: const Text("cancel"),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    index == 0
                        ? add(AdminHomeScreenGLicenseRenewEvent())
                        : add(AdminHomeScreenUpdateProfileClickedEvent());
                  },
                  child: Text(index == 0 ? "Pay Now" : "Proceed Next"),
                ),
              ],
      ),
    );
  }

  Widget _dialogButton({
    required BuildContext context,
    required String label,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10.h),
      width: 90.w,
      height: 40.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey),
      ),
      child: InkWell(
        onTap: onTap,
        child: Center(
          child: Text(
            label,
            textScaleFactor: 1,
            style: GoogleFonts.roboto(
              fontSize: 11.sp,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Future<dynamic> initializeFirebaseMessaging() async {
    NotificationSettings settings = await FirebaseMessaging.instance.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    notificationsAllowed = settings.authorizationStatus == AuthorizationStatus.authorized ||
        settings.authorizationStatus == AuthorizationStatus.provisional;

    try {
      FirebaseMessaging.instance.setAutoInitEnabled(true);
      firebaseToken = await FirebaseMessaging.instance.getToken();
      if (firebaseToken != null && firebaseToken!.isNotEmpty) {
        return true;
      }
    } catch (e) {
      return e.toString();
    }
  }
}
